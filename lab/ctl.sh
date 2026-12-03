#!/usr/bin/env bash
# WordPress research-lab controller — loopback only, never prints secrets.
#
#   ctl.sh init-accounts                 create fixtures/accounts.env with random test passwords (once)
#   ctl.sh init-db                       initialise MariaDB datadir, set root pw, create lab user (once)
#   ctl.sh start-db | stop-db            MariaDB (127.0.0.1:3306)
#   ctl.sh install <slug> [plugin.zip]   fresh WordPress in wordpress/<slug>, DB lab_<slug>, 4 test identities
#   ctl.sh snapshot <slug>               freeze clean state → snapshots/<slug>/
#   ctl.sh reset <slug>                  restore <slug> from snapshot (DB + files) and restart web
#   ctl.sh verify-reset <slug>           restore, prove DB dump + file tree are byte-identical to snapshot, then serve
#   ctl.sh start-web <slug> | stop-web   PHP built-in server on 127.0.0.1:8080 (4 workers)
#   ctl.sh start <slug> | stop           db + web for <slug> / everything
#   ctl.sh verify-login <slug> <role>    HTTP login smoke test (checks auth cookie)
#   ctl.sh listeners                     list sockets; FAIL if anything is not loopback
#   ctl.sh status
set -euo pipefail
CONF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$CONF_DIR/lab.conf"
ACCOUNTS="$LAB_DIR/fixtures/accounts.env"
RUN="$LAB_DIR/run"; LOGS="$LAB_DIR/logs"; SNAP="$LAB_DIR/snapshots"
SOCK="$LAB_DIR/database/run/mysqld.sock"
export WP_CLI_CONFIG_PATH="$LAB_DIR/wp-cli.yml"
export WP_CLI_CACHE_DIR="$RUN/wp-cli-cache"
WP=(php "$WP_CLI_PHAR" --allow-root)   # sandbox is container-root by design
NETLOG="$LAB_ROOT/logs/network.log"

say(){ printf '%s\n' "$*"; }
die(){ printf 'ERROR: %s\n' "$*" >&2; exit 1; }
netlog(){ printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >> "$NETLOG"; }
usage(){ sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'; }
sane_slug(){ [[ "$1" =~ ^[a-z0-9][a-z0-9_-]{0,30}$ ]] || die "slug must match [a-z0-9][a-z0-9_-]{0,30} (got '$1')"; }
dbname(){ echo "${DB_NAME_PREFIX}$(echo "$1" | tr '-' '_')"; }

# ---------- credentials ----------
gen_secret(){ openssl rand -base64 36 | tr -d '/+=' | cut -c1-32; }   # alnum only
init_accounts(){
  if [[ -f $ACCOUNTS ]]; then say "accounts: already exist, not overwriting"; return; fi
  ( umask 077; cat > "$ACCOUNTS" <<EOF
# LOCAL LAB TEST CREDENTIALS ONLY. chmod 600. Never read into model context or reports.
DB_ROOT_PASSWORD=$(gen_secret)
DB_PASSWORD=$(gen_secret)
WP_ADMIN_PASSWORD=$(gen_secret)
WP_EDITOR_PASSWORD=$(gen_secret)
WP_CONTRIBUTOR_PASSWORD=$(gen_secret)
WP_SUBSCRIBER_PASSWORD=$(gen_secret)
EOF
  )
  say "accounts: created fixtures/accounts.env (mode 600) with fresh random test passwords"
}
load_accounts(){ [[ -f $ACCOUNTS ]] || die "fixtures/accounts.env missing — run: ctl.sh init-accounts"; . "$ACCOUNTS"; }   # NOT exported

# ---------- mysql helpers (passwords go through 600 temp files, never argv) ----------
# mk_cnf <user> <password> [socket]  → path to a 600 temp defaults file (caller must rm)
mk_cnf(){ local f; f=$(mktemp "$RUN/.cnf.XXXXXX"); chmod 600 "$f"
  if [[ "${3:-}" == socket ]]; then printf '[client]\nsocket=%s\nuser=%s\npassword="%s"\n' "$SOCK" "$1" "$2" > "$f"
  else printf '[client]\nhost=%s\nport=%s\nuser=%s\npassword="%s"\n' "$DB_HOST" "$DB_PORT" "$1" "$2" > "$f"; fi; echo "$f"; }
# root exists only as 'root'@'localhost' → Unix socket, never TCP
db_root(){ local c; c=$(mk_cnf root "$DB_ROOT_PASSWORD" socket); mariadb --defaults-extra-file="$c" "$@"; local rc=$?; rm -f "$c"; return $rc; }
db_alive(){ [[ -S $SOCK ]] || return 1; [[ -n ${DB_ROOT_PASSWORD:-} ]] && . "$ACCOUNTS" 2>/dev/null || load_accounts
  local c; c=$(mk_cnf root "$DB_ROOT_PASSWORD" socket); mariadb-admin --defaults-extra-file="$c" ping >/dev/null 2>&1; local rc=$?; rm -f "$c"; return $rc; }

# ---------- database ----------
init_db(){
  load_accounts
  if [[ -d $LAB_DIR/database/data/mysql ]]; then say "db: datadir already initialised"; return; fi
  mkdir -p "$LAB_DIR/database/data" "$LAB_DIR/database/run" "$RUN"
  chown mysql:mysql "$LAB_DIR/database/data" "$LAB_DIR/database/run"; chmod 700 "$LAB_DIR/database/data" "$LAB_DIR/database/run"
  mariadb-install-db --datadir="$LAB_DIR/database/data" --user=mysql --auth-root-authentication-method=normal --skip-test-db >/dev/null
  say "db: datadir initialised"
  (cd / && exec setsid --fork nohup /usr/sbin/mariadbd --defaults-file="$LAB_DIR/database/my.cnf" >/dev/null 2>&1 </dev/null)
  for i in $(seq 1 30); do [[ -S $SOCK ]] && mariadb --socket="$SOCK" -uroot -e 'SELECT 1' >/dev/null 2>&1 && break; sleep 1; done
  mariadb --socket="$SOCK" -uroot <<SQL || die "could not set root password"
ALTER USER 'root'@'localhost' IDENTIFIED BY '$DB_ROOT_PASSWORD';
CREATE USER IF NOT EXISTS '$DB_USER'@'127.0.0.1' IDENTIFIED BY '$DB_PASSWORD';
CREATE USER IF NOT EXISTS '$DB_USER'@'localhost' IDENTIFIED BY '$DB_PASSWORD';
GRANT ALL PRIVILEGES ON \`lab\_%\`.* TO '$DB_USER'@'127.0.0.1';
GRANT ALL PRIVILEGES ON \`lab\_%\`.* TO '$DB_USER'@'localhost';
FLUSH PRIVILEGES;
SQL
  say "db: root password set, user '$DB_USER' created (grant: lab\\_%.* only)"
}
start_db(){
  if db_alive; then say "db: already up"; return; fi
  load_accounts
  [[ -d $LAB_DIR/database/data/mysql ]] || die "datadir not initialised — run: ctl.sh init-db"
  mkdir -p "$RUN"
  (cd / && exec setsid --fork nohup /usr/sbin/mariadbd --defaults-file="$LAB_DIR/database/my.cnf" >/dev/null 2>&1 </dev/null)
  for i in $(seq 1 30); do db_alive && { say "db: up (127.0.0.1:$DB_PORT, ${i}s)"; return 0; }; sleep 1; done
  die "mariadb did not start — see $LAB_DIR/database/run/mysql.err"
}
stop_db(){
  if db_alive; then db_root -e "SHUTDOWN"; for i in $(seq 1 20); do db_alive || break; sleep 1; done; say "db: stopped"
  else say "db: not running"; fi
}

# ---------- web ----------
web_running(){ pgrep -f "php.*-S $WEB_HOST:$WEB_PORT" >/dev/null; }
stop_web(){ if web_running; then pkill -f "php.*-S $WEB_HOST:$WEB_PORT"; sleep 1; say "web: stopped"; else say "web: not running"; fi; }
start_web(){
  local slug="$1"; sane_slug "$slug"; [[ -f $LAB_DIR/wordpress/$slug/wp-config.php ]] || die "no install for '$slug'"
  stop_web >/dev/null
  mkdir -p "$RUN/wp-cli-cache" "$LOGS"
  (cd / && PHP_CLI_SERVER_WORKERS="$PHP_CLI_SERVER_WORKERS" exec setsid --fork nohup php \
      -d display_errors=0 -d log_errors=1 -d error_log="$LOGS/php-$slug.error.log" \
      -d memory_limit=256M -d upload_max_filesize=32M -d post_max_size=32M -d max_execution_time=120 -d date.timezone=UTC \
      -S "$WEB_HOST:$WEB_PORT" -t "$LAB_DIR/wordpress/$slug" "$LAB_DIR/router.php" \
      >>"$LOGS/php-$slug.access.log" 2>&1 </dev/null)
  for i in $(seq 1 20); do web_running && break; sleep 0.5; done
  web_running || die "php server failed to start — see $LOGS/php-$slug.access.log"
  echo "$slug" > "$RUN/web.slug"; sleep 0.5
  say "web: http://$WEB_HOST:$WEB_PORT → wordpress/$slug  ($(pgrep -f "php.*-S $WEB_HOST:$WEB_PORT" | wc -l) php procs: 1 parent + $PHP_CLI_SERVER_WORKERS workers)"
}

# ---------- wordpress ----------
install_wp(){
  local slug="$1" plugin="${2:-}"; sane_slug "$slug"
  load_accounts; start_db; stop_web >/dev/null || true
  local dir="$LAB_DIR/wordpress/$slug" db; db=$(dbname "$slug")
  rm -rf "$dir"; mkdir -p "$dir"; chmod 700 "$LAB_DIR/wordpress"
  local -a cv=(--locale="$WP_LOCALE"); [[ -n $WP_CORE_VERSION ]] && cv+=(--version="$WP_CORE_VERSION")
  say "install [$slug]: downloading core${WP_CORE_VERSION:+ $WP_CORE_VERSION} (${WP_LOCALE})"
  netlog "api.wordpress.org downloads.wordpress.org  wp core download ($slug)"
  "${WP[@]}" core download --path="$dir" "${cv[@]}" | sed 's/^/   /'
  "${WP[@]}" config create --path="$dir" --dbname="$db" --dbuser="$DB_USER" --dbpass="$DB_PASSWORD" --dbhost="$DB_HOST" \
      --dbcharset="$WP_DB_CHARSET" --dbcollate="$WP_DB_COLLATE" --skip-check | sed 's/^/   /'
  "${WP[@]}" config set DISABLE_WP_CRON true --raw --path="$dir"
  "${WP[@]}" config set WP_AUTO_UPDATE_CORE false --raw --path="$dir"
  "${WP[@]}" config set WP_DEBUG true --raw --path="$dir"
  "${WP[@]}" config set WP_DEBUG_LOG true --raw --path="$dir"
  "${WP[@]}" config set WP_DEBUG_DISPLAY false --raw --path="$dir"
  "${WP[@]}" config set WP_CACHE false --raw --path="$dir"
  "${WP[@]}" config set AUTOMATIC_UPDATER_DISABLED true --raw --path="$dir"
  mkdir -p "$dir/wp-content/mu-plugins"; cp "$LAB_DIR/fixtures/lab-determinism.php" "$dir/wp-content/mu-plugins/"
  say "install [$slug]: mu-plugin lab-determinism.php installed (no core update pings / scheduler writes)"
  db_root -e "DROP DATABASE IF EXISTS \`$db\`"      # reinstall-safe
  "${WP[@]}" db create --path="$dir" | sed 's/^/   /'
  "${WP[@]}" core install --path="$dir" --url="http://$WEB_HOST:$WEB_PORT" --title="Research Lab ($slug)" \
      --admin_user="$WP_ADMIN_USER" --admin_password="$WP_ADMIN_PASSWORD" --admin_email="$WP_ADMIN_EMAIL" --skip-email | sed 's/^/   /'
  "${WP[@]}" user create editor editor@lab.example.invalid --role=editor --user_pass="$WP_EDITOR_PASSWORD" --porcelain --path="$dir" >/dev/null
  "${WP[@]}" user create contributor contributor@lab.example.invalid --role=contributor --user_pass="$WP_CONTRIBUTOR_PASSWORD" --porcelain --path="$dir" >/dev/null
  "${WP[@]}" user create subscriber subscriber@lab.example.invalid --role=subscriber --user_pass="$WP_SUBSCRIBER_PASSWORD" --porcelain --path="$dir" >/dev/null
  say "install [$slug]: identities administrator/editor/contributor/subscriber created"
  # deterministic content: remove sample post, sample page, sample comment
  local ids; ids=$("${WP[@]}" post list --path="$dir" --post_type=post,page --format=ids); [[ -n $ids ]] && "${WP[@]}" post delete $ids --force --path="$dir" >/dev/null
  local cids; cids=$("${WP[@]}" comment list --path="$dir" --format=ids); [[ -n $cids ]] && "${WP[@]}" comment delete $cids --force --path="$dir" >/dev/null
  "${WP[@]}" option update blogdescription "Local research lab" --path="$dir" >/dev/null
  "${WP[@]}" option update timezone_string "UTC" --path="$dir" >/dev/null
  if [[ -n $plugin ]]; then
    [[ -f $plugin ]] || die "plugin archive not found: $plugin"
    say "install [$slug]: installing plugin archive $(basename "$plugin") (NOT activated)"
    "${WP[@]}" plugin install "$plugin" --path="$dir" | sed 's/^/   /'
  fi
  say "install [$slug]: done → $dir  (db $db)"
}

snapshot_wp(){
  local slug="$1"; sane_slug "$slug"; load_accounts; start_db
  local dir="$LAB_DIR/wordpress/$slug" db; db=$(dbname "$slug"); [[ -f $dir/wp-config.php ]] || die "no install for '$slug'"
  stop_web >/dev/null || true      # freeze: no traffic during snapshot
  local out="$SNAP/$slug"; rm -rf "$out"; mkdir -p -m 700 "$out"
  local c; c=$(mk_cnf root "$DB_ROOT_PASSWORD" socket)
  mariadb-dump --defaults-extra-file="$c" --single-transaction --skip-comments --skip-dump-date --routines --triggers --events "$db" > "$out/db.sql"; rm -f "$c"
  tar -C "$dir" -czf "$out/files.tgz" .
  "${WP[@]}" plugin list --path="$dir" --fields=name,status,version --format=json --skip-update-check > "$out/plugins.json"
  "${WP[@]}" theme list  --path="$dir" --fields=name,status,version --format=json --skip-update-check > "$out/themes.json"
  "${WP[@]}" user list   --path="$dir" --fields=ID,user_login,user_email,roles --format=json > "$out/users.json"
  "${WP[@]}" post list   --path="$dir" --post_type=post,page --fields=ID,post_title,post_type,post_status --format=json > "$out/posts.json"
  "${WP[@]}" core version --path="$dir" > "$out/core-version.txt"
  (cd "$out" && sha256sum db.sql files.tgz > SHA256SUMS)
  say "snapshot [$slug]: $out"; ls -l "$out" | awk 'NR>1{printf "   %8d  %s\n",$5,$9}'
}

restore_wp(){   # DB + files only; no web traffic. Caller has already checked the snapshot hashes.
  local slug="$1"; local dir="$LAB_DIR/wordpress/$slug" db; db=$(dbname "$slug"); local snap="$SNAP/$slug"
  stop_web >/dev/null || true
  local c; c=$(mk_cnf root "$DB_ROOT_PASSWORD" socket)
  mariadb --defaults-extra-file="$c" -e "DROP DATABASE IF EXISTS \`$db\`; CREATE DATABASE \`$db\` CHARACTER SET $WP_DB_CHARSET COLLATE $WP_DB_COLLATE;"
  mariadb --defaults-extra-file="$c" "$db" < "$snap/db.sql"; rm -f "$c"
  rm -rf "$dir"; mkdir -p "$dir"; tar -C "$dir" -xzf "$snap/files.tgz"
}
db_dump_sha(){  # sha256 of a deterministic dump of <slug>'s DB (same flags as snapshot)
  local db; db=$(dbname "$1"); local c; c=$(mk_cnf root "$DB_ROOT_PASSWORD" socket)
  mariadb-dump --defaults-extra-file="$c" --single-transaction --skip-comments --skip-dump-date --routines --triggers --events "$db" | sha256sum | cut -d' ' -f1; rm -f "$c"
}
reset_wp(){
  local slug="$1"; sane_slug "$slug"; load_accounts; start_db
  local snap="$SNAP/$slug"; [[ -f $snap/db.sql && -f $snap/files.tgz ]] || die "no snapshot for '$slug'"
  (cd "$snap" && sha256sum -c --quiet SHA256SUMS) || die "snapshot integrity check FAILED"
  restore_wp "$slug"
  say "reset [$slug]: database dropped/recreated + dump restored, files restored from snapshot"
  start_web "$slug"
  verify_state "$slug"
}
verify_reset(){   # prove the RESTORE itself is byte-identical, before any HTTP request is served
  local slug="$1"; sane_slug "$slug"; load_accounts; start_db
  local snap="$SNAP/$slug"; [[ -f $snap/db.sql && -f $snap/files.tgz ]] || die "no snapshot for '$slug'"
  (cd "$snap" && sha256sum -c --quiet SHA256SUMS) || die "snapshot integrity check FAILED"
  restore_wp "$slug"
  local db_live db_snap tree_live tree_snap
  db_live=$(db_dump_sha "$slug"); db_snap=$(sha256sum "$snap/db.sql" | cut -d' ' -f1)
  tree_live=$(cd "$LAB_DIR/wordpress/$slug" && find . -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum | cut -d' ' -f1)
  local tmp; tmp=$(mktemp -d); tar -C "$tmp" -xzf "$snap/files.tgz"
  tree_snap=$(cd "$tmp" && find . -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum | cut -d' ' -f1); rm -rf "$tmp"
  say "verify-reset [$slug] (no HTTP served since restore):"
  say "   db dump   live $db_live"; say "   db dump   snap $db_snap  $([[ $db_live == "$db_snap" ]] && echo MATCH || echo DIFFERENT)"
  say "   file tree live $tree_live"
  say "   file tree snap $tree_snap  $([[ $tree_live == "$tree_snap" ]] && echo MATCH || echo DIFFERENT)"
  start_web "$slug"; verify_state "$slug"
  local db_after; db_after=$(db_dump_sha "$slug")
  say "   db dump after WP-CLI state checks + first HTTP request (informational; WordPress performs its own bookkeeping writes): $([[ $db_after == "$db_snap" ]] && echo 'unchanged' || echo 'changed (expected: core schedules cron housekeeping / transients)')"
  [[ $db_live == "$db_snap" && $tree_live == "$tree_snap" ]] || die "restore is not byte-identical to the snapshot"
}

# ---------- verification ----------
verify_state(){
  local slug="$1"; local dir="$LAB_DIR/wordpress/$slug"
  local roles core plugins posts
  roles=$("${WP[@]}" user list --path="$dir" --format=json | jq -r 'map(.roles)|sort|group_by(.)|map("\(.[0])=\(length)")|join(" ")')
  core=$("${WP[@]}" core version --path="$dir")
  plugins=$("${WP[@]}" plugin list --path="$dir" --field=name --format=json --skip-update-check | jq -r 'join(", ")')
  posts=$("${WP[@]}" post list --path="$dir" --post_type=post,page --format=count)
  say "state [$slug]: WP $core | users: $roles | plugins: $plugins | posts+pages: $posts"
  local code; code=$(curl -s -o /dev/null -m 10 -w '%{http_code}' "http://$WEB_HOST:$WEB_PORT/wp-login.php"); say "http: wp-login.php -> $code"
  [[ $code == 200 ]] || die "web check failed"
}
verify_login(){
  local slug="$1" role="$2" u p; load_accounts; start_db
  web_running || die "web not running"
  case "$role" in
    administrator) u=$WP_ADMIN_USER p=$WP_ADMIN_PASSWORD;;
    editor) u=editor p=$WP_EDITOR_PASSWORD;; contributor) u=contributor p=$WP_CONTRIBUTOR_PASSWORD;;
    subscriber) u=subscriber p=$WP_SUBSCRIBER_PASSWORD;; *) die "unknown role '$role'";; esac
  local jar; jar=$(mktemp "$RUN/.cookies.XXXXXX"); chmod 600 "$jar"
  curl -s -o /dev/null -m 15 -c "$jar" "http://$WEB_HOST:$WEB_PORT/wp-login.php"
  local code; code=$(printf 'data = "log=%s&pwd=%s&wp-submit=Log+In&redirect_to=%%2Fwp-admin%%2F&testcookie=1"\n' "$u" "$p" \
      | curl -s -o /dev/null -m 15 -b "$jar" -c "$jar" -w '%{http_code}' -K - "http://$WEB_HOST:$WEB_PORT/wp-login.php")
  if grep -q 'wordpress_logged_in_' "$jar"; then rm -f "$jar"; say "login [$slug]: $role → HTTP $code, authenticated cookie issued ✓"
  else rm -f "$jar"; die "login failed for $role (HTTP $code)"; fi
}
listeners(){
  say "listening sockets:"; ss -tlnpH | awk '{printf "   %-24s %s\n",$4,$6}'
  local bad; bad=$(ss -tlnH | awk '{print $4}' | grep -vE '^(127\.0\.0\.1|\[::1\]):' || true)
  [[ -z $bad ]] && say "listeners: loopback-only ✓" || die "NON-LOOPBACK LISTENER(S): $bad"
}
status(){
  if db_alive; then say "db : up  $(mariadb --version | cut -d, -f1)  127.0.0.1:$DB_PORT"; else say "db : down"; fi
  if web_running; then say "web: up  http://$WEB_HOST:$WEB_PORT → wordpress/$(cat "$RUN/web.slug" 2>/dev/null || echo '?')"; else say "web: down"; fi
  listeners
  say "installs: $(ls "$LAB_DIR/wordpress" 2>/dev/null | tr '\n' ' ')"
  say "snapshots: $(ls "$SNAP" 2>/dev/null | tr '\n' ' ')"
}

# ---------- dispatch ----------
cmd="${1:-}"; shift || true
mkdir -p "$RUN"
case "$cmd" in
  init-accounts) init_accounts;; init-db) init_db;; start-db) start_db;; stop-db) stop_db;;
  install) [[ $# -ge 1 ]] || die "install needs <slug>"; install_wp "$@";;
  snapshot) [[ $# -eq 1 ]] || die "snapshot needs <slug>"; snapshot_wp "$@";;
  reset) [[ $# -eq 1 ]] || die "reset needs <slug>"; reset_wp "$@";;
  verify-reset) [[ $# -eq 1 ]] || die "verify-reset needs <slug>"; verify_reset "$@";;
  start-web) [[ $# -eq 1 ]] || die "start-web needs <slug>"; start_web "$@";;
  stop-web) stop_web;;
  start) [[ $# -eq 1 ]] || die "start needs <slug>"; start_db; start_web "$1"; verify_state "$1";;
  stop) stop_web; stop_db;;
  verify-login) [[ $# -eq 2 ]] || die "verify-login needs <slug> <role>"; verify_login "$@";;
  listeners) listeners;;
  status) status;;
  *) usage; exit 1;;
esac