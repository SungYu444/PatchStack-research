# Targets
Sanitized progress index (COMPACT FORM). No findings, no attack-surface details, no hypotheses.
NOTE 2026-12-21T07:2xZ: the long-form index (one descriptive row per target cycle) was replaced by this
compact index after a partial write truncated the file on the research branch. The full long-form index
is intact in the main branch history and as staged local copies; restoring it here is queued as the next
parent action. Rows below are regenerated from the local research registers and are truthful but
abbreviated; per-cycle detail lives in the local research tree.

As of 2026-12-23T12:29Z: 300 closed target cycles; 2 reopened (review pending); 3 open (easy-mcp-ai, spectra-blocks, cf7-redirect-thank-you-page). Six reproduced findings pending independent review. T290 feed-them-social 4.4.3 closed clean this pass (full in-session review of 46 PHP files, no lab install: every admin-ajax handler nonce+capability or nonce+edit_posts-in-writer gated, the single nopriv pagination handler renders only the public feed shortcode with host-allowlisted next URLs; token-encryption IDOR fix verified present in HEAD; is_admin() registration gate recorded as vacuous-for-ajax hardening note). T291 xcloner-backup-and-restore 4.9.0 closed clean this pass (static triage closure, no lab install: zero in-scope-actor surface - no nopriv/REST/shortcode/front-end hook; all 20 admin-ajax + 1 admin-post handlers open with a delegated nonce+manage_options gate helper that throws uncaught; artifact-exposure and raw-SQL leads closed by triage clauses - disclosure class routes VDP-only and the software has no program, admin-only actors, int-sanitized callers). T292 soro-seo 1.5.0 closed clean this pass (quick-negative with live dynamic confirmation on a lab install: single-file SaaS publishing connector; all four soro/v1 REST routes 401 anonymously, valid-key positive control 201 proving the key is the only gate; CSPRNG 256-bit key, hash_equals, fails closed when unset; 1.4.3 CSRF fix pair verified complete; rest_authentication_errors bypass filter scoped, self-re-authenticating, fail-closed). T294 ssl-insecure-content-fixer 2.8.0 closed clean this pass (quick-negative with live dynamic confirmation on a lab install: output-filter plugin, 12 PHP files, full codebase read; zero REST/nopriv/admin_post registrations and zero SQL/file/outbound sinks; anonymous admin-ajax handler dies 0/400; the direct non-WP nowp/ajax.php endpoint refuses anonymous requests 403 and refused an offline-computed token because its fingerprint inputs differ per PHP runtime - hardening notes only, no finding). T300 ocean-product-sharing 2.2.5 closed clean this pass (static triage closure, no lab install: zero request-input surface - no AJAX/REST/admin-post registrations, no superglobal reads, no sinks, no writes; render template fully escaped incl. a mailto protocol allowlist; administrator-only unsanitized head-CSS concatenation recorded as hardening note). T301 gallery-custom-links 2.3.9 closed clean this pass (static full-tree review + dynamic round-trip validation on a fresh stock lab install: default OB+HtmlDomParser then DiDom engine; contributor-authored probe posts and an approved unauthenticated comment re-serialized safely under both engines - kses normalization upstream plus parser re-encoding are the controls; libxml delimiter switching correct for both single-quote and entity-encoded shapes; admin REST registration-time-gated plus per-route callbacks; one public read-only link-meta route by design; no telemetry; hypotheses H-1/H-2 rejected with named controls, H-3 admin-configured class, H-4/H-5 hardening notes). T302 custom-order-statuses-woocommerce 3.0.2 closed clean this pass (never-audited lane, akismet control passed; 22 PHP files full read + invariants.py role matrix + anonymous/Subscriber dynamic round-trip on a WooCommerce-parent lab install with egress mitigation applied pre-activation: all 12 cos-pro/v1 REST routes 401 anon / 403 subscriber / 403 editor / 200 administrator, both vendor-component AJAX handlers refused at subscriber tier, the nonce-only deactivation handler's nonce unmintable below admin, front-end filters leave ownership in WooCommerce core; unescaped admin-meta CSS interpolation recorded as actor-ineligible hardening note; lab DB test credential rotation incident disclosed in the closing report). T303 socialsnap 1.7.1 closed clean this pass (static quick-negative, no lab install: 53 PHP files full-census read + invariants.py zero flags; the five nopriv share/click handlers rebuild payloads server-side from allowlisted networks and published-post IDs, IP derived REMOTE_ADDR-only; zero unserialize sites remain from the 1.5 POI fix lineage; all settings handlers nonce+manage_options, import admin-only JSON; outbound count queries target fixed per-network endpoints with server-derived URLs; 1.7 AI-share buttons are a fixed endpoint allowlist with rawurlencode).

T299 zero-bs-crm 6.8.8 closed clean 2026-12-23 (never-audited lane, 30k installs; ten hypotheses all rejected or closed clean: legacy /zbs_api dual hash_equals fail-closed and extension-gated by default, REST v4 default-off feature flag, admin AJAX census 67/67 gated, lead-form notes XSS rejected by input-encode + render-time allowlist double control; client portal endpoints verified statement-wise and live-anon - every endpoint serves the byte-identical login gate anonymously and single-object reads pass a per-object authorization function bound to the current user's proof-of-email-confirmed contact, with draft refusal and opt-in-only hash links; export tools CRM-admin-gated with nonce and field-list filtering; easy-access links default off). Subscriber-side differential recorded as code-derived only.

T296 duplicate-pages-posts 1.5 closed clean this pass (quick-negative with live dynamic confirmation on a lab install: single 209-line PHP file, full file read; the one admin_action endpoint is stacked auth_redirect then per-object nonce bound to the object id then edit_post + create_posts caps, terms behind assign_terms; anonymous request 302 to wp-login, Subscriber with forged nonce 403 wp_die, administrator positive control through the real print-site link duplicated live; meta-copy channel privilege-bridged only as far as edit_post on the original reaches; no REST/shortcode/nopriv/telemetry). T293 website-llms-txt 8.6.5 closed clean this pass (quick-negative with live dynamic confirmation on a lab install under the egress mitigation: 19 PHP files reviewed in-session, all 7 admin-ajax + 2 admin-post handlers manage_options-gated with the gate before any side effect, proven live as Subscriber and Contributor with lifted administrator nonces plus an administrator positive control; no nopriv twin, no REST route, no shortcode/ability; document served text/plain + nosniff with no HTML sink; artifact census clean - temp scratch promoted and removed, log writer is dead code with zero call sites; the one raw SQL interpolation is closed by the sanitize_key + public-post-type whitelist control; access-layer residual routes VDP-only and the software has no program, closed at triage). T295 modular-connector 3.4.1 closed clean this pass (advisory-history lane, live lab closure under the egress mitigation: framework-style connector, 285 first-party PHP files; all 40+ management routes served only via wp-load.php direct entry behind a per-site JWT gate (algorithm whitelist, timing-safe comparisons, client_id and loopback-nonce binding) plus a vendor-API request fetch, fail-closed on unpaired installs; proven live: forged-signature and garbage-credential probes on all three request types answer 404 with zero credentials provisioned; the fix release's new artifact machinery uses per-purpose HMAC tokens keyed from wp-config salts (placeholder salt refused) with stale-folder sweep, token folders and deny files confirmed on disk; front-end readers act only on manager-set data).

T297 food-and-drink-menu 2.9.0 closed clean this pass (advisory-history lane, quick-negative with live dynamic confirmation on a lab install under the egress mitigation: 369 PHP files; the free build is an entitlement shell - ordering, payment, table context, import/export, discounts and the order API require an implementation contract supplied only by the paid FSP Premium Helper, so can_execute() is false everywhere and the implementation classes (fdmOrderingAjax, table/export/import workers, order workflow) do not exist in the free archive - a double gate; the historical advisories (unauth RCE <= 2.2.0, 2026-06 BAC fixed in 2.5.3) belong to the pre-shell architecture and the post-advisory 2.9.0 feature code is Helper-owned; live: all five cart/order nopriv actions 403 fdm_ordering_suspended, stripe intent 400, table-context clear nonce-refused -1, item-details bogus id 404, price nopriv twin dead-pointer error JSON; walkthrough handlers nonce (manage_options-screen-minted) + edit_posts; no REST route; register_rest_field get-only with password guards).

T298 newsletter-optin-box 4.5.2 closed clean this pass (first full dynamic pass of this target on a lab install under the egress mitigation, 385 PHP files: anonymous REST surface gated - bounce webhook garbage-code 401, subscriber REST 401, the campaigns route set does not register on a default install; public form endpoint filters undeclared keys - a canary POST carrying forged status/confirm-key/ip-address stored only server-generated values; the custom-forms path maps request keys through a fixed alias allowlist so attackers control values, never target keys; preferences status forging refused - a pending canary with its own valid key and forged subscribed status stayed pending under double opt-in; admin render sites terminal-filtered - list-table display ends in wp_kses_post, records screens escaped; a readonly-prop bulk-update bypass exists but only for a capability held by administrators - hardening note; all 8 hypothesis rows rejected, no finding).

| Target | Status |
|---|---|
| newsletter-optin-box | closed 2026-12-23 — no eligible finding |
| duplicate-pages-posts | closed 2026-12-22 — no eligible finding; quick-negative with live dynamic confirmation (single 209-line PHP file, full read, lab install): admin_action endpoint gated auth_redirect then per-object nonce (id-bound) then edit_post + create_posts meta-caps, term assignment behind assign_terms; differential proven live (anonymous 302 to wp-login, subscriber forged-nonce 403 wp_die, administrator real-link positive control duplicated a draft); meta-copy bridged only as far as edit_post on the original; no REST, shortcode, nopriv twin or telemetry |
| modular-connector | closed 2026-12-22 — no eligible finding; live lab quick-negative, advisory-history lane (framework-style remote-management connector, no lab-pairing): all management routes behind a per-site JWT (HMAC from client_secret, algorithm whitelist, timing-safe compares, client_id + loopback-nonce binding) and a vendor-API request fetch; unpaired install fails closed at every gate — forged/garbage-credential probes on oauth/request/loopback types all 404 live, no credential options exist; artifact machinery (post-fix) tokenised per-purpose from wp-config salts, placeholder refused, stale sweep; no WP-hook surface at all (framework router read by hand); server-side artifact questions left UNKNOWN (lab router is not the real server) |
| easy-mcp-ai | OPEN — dynamic pass pending |
| spectra-blocks | OPEN — independent review pending |
| cf7-redirect-thank-you-page | OPEN 2026-12-22 — one reproduced finding pending independent review; rules-fit HOLD (class-limited object); fail-closed remediation proposal with regression pair completed on the lab copy (details local-only) |
| website-llms-txt | closed 2026-12-22 — no eligible finding; quick-negative with live dynamic confirmation (19 PHP files, lab install + egress mitigation): all AJAX/admin-post handlers manage_options-gated, live-proven with lifted admin nonces (subscriber/contributor denied JSON, admin positive control success); no anonymous surface beyond the public document (text/plain + nosniff, no HTML sink); artifacts clean; access-layer residual VDP-only triage-closed (no program) |
| soro-seo | closed 2026-12-22 — no eligible finding; quick-negative with live dynamic confirmation (single-file SaaS publishing connector, lab install + anonymous probes): all four soro/v1 REST routes 401 anonymously (no key and wrong key), positive control 201 with the valid key proving the key is the only gate; key = CSPRNG 256-bit, hash_equals compared, fails closed when unset; admin handlers (key regen, author/category options) nonce+manage_options — the 1.4.3 CSRF fix pair verified complete; rest_authentication_errors bypass filter properly scoped and self-re-authenticating (fail-closed; no-op under pretty permalinks = functional note) |
| ssl-insecure-content-fixer | closed 2026-12-22 — no eligible finding; quick-negative with live dynamic confirmation (12 PHP files, full codebase read, lab install): zero REST/nopriv/admin_post/shortcode registrations, zero SQL/file-write/unserialize/outbound sinks; content filters are deterministic http→https prefix rewrites inside matched URL spans (no markup synthesis); settings path whitelisted + manage_options; the non-WP nowp/ajax.php endpoint (htaccess-granted) is gated by an HMAC token keyed with a PUBLIC constant over server-fingerprint inputs + a 6h tick — anonymous requests refused 403 live, and an offline-computed token was refused because the fingerprint differs per PHP runtime; hardcoded-key + $_SERVER-print_r-minus-blacklist patterns recorded as hardening notes (disclosure class) |
| wcboost-wishlist | closed 2026-12-22 — no eligible finding; static quick-negative (46 PHP files, WooCommerce wishlist plugin, no lab install), 4 hypotheses rejected; entry points registered through the WooCommerce wc_ajax_ hook family (invisible to wp_ajax_ greps); strongest lead (trashed-wishlist restore action lacking an ownership gate) closed in code: the 64-bit random wishlist token is never disclosed off-owner |
| enable-abilities-for-mcp | closed 2026-12-22 — no eligible finding; static closure (worker pass, no lab install: WP 6.9 core requirement unmet), 6 hypotheses rejected; strongest lead (OAuth consent CSRF / one-click victim approval) closed in code: consent POST carries a session-bound nonce re-checked before the one-time state transient is consumed, deliberate Allow click required, auth code binds PKCE challenge + server-side redirect_uri, token exchange atomic with exact redirect_uri match |
| image-watermark | closed 2026-12-21 — no eligible finding; clean-copy backups behind an Apache-only rule recorded as vendor note (excluded class) |
| logo-showcase-ultimate | closed 2026-12-21 — one defect reproduced (limited traversal image write, extension/content-restricted, hardening-note class), not bounty-eligible; 4 hypotheses rejected |
| digital-signature-for-contact-form-7 | closed 2026-12-21 — no eligible finding; anonymous signature-file write sink closed statically (extension forced .png, no overwrite); submitters' signature images web-readable with guessable names recorded as vendor note (excluded PII class) |
| wp-gpx-maps | closed 2026-12-21 — no eligible finding; 12 hypotheses rejected on static review (attribute/output escaping verified statement by statement); REST track-inventory doc-mismatch recorded as vendor note (excluded class) |
| text-to-audio | closed 2026-12-21 — no eligible finding; static quick-negative: visitor-called MP3-generation write surface swept by a dedicated server-side gate (names/paths server-decided); Contributor-tier upload byte-sniffed with server-side name+dir; unsanitized analytics storage renders as escaped numeric aggregates (code-derived closure, dynamic spot-check optional) |
| embed-form | closed 2026-12-21 — no eligible finding; static quick-negative (23 files, no lab install: vendor telemetry present): all REST routes capability-gated; embed renderer funnels shortcode+block through ctype_digit form ID, host allowlist and esc_url/esc_attr; API key encrypted at rest and stripped from every read path; unauthenticated GET theme-styles route returns only the site's own public theme styles (hardening note); arbitrary-host Enterprise bind requires admin consent (design note on hostname check) |
| gallery-custom-links | closed 2026-12-23 — no eligible finding; static full-tree review + dynamic round-trip validation (lab install, default options, both parsing engines): contributor-authored markup and unauthenticated comment content re-serialize safely (kses normalization + parser re-encoding are the controls; libxml quote-delimiter switching correct); REST admin-gated at registration and per-route; single public read-only link-meta route by design; no telemetry |
| 404-to-301 | closed — no eligible finding |
| a3-lazy-load | closed — no eligible finding |
| absolute-reviews | closed — no eligible finding |
| activelayer-anti-spam-spam-protection-for-forms-comments | closed — no eligible finding |
| add-search-to-menu | closed — no eligible finding |
| addonskit-for-elementor | closed — no eligible finding |
| adminify | closed — no eligible finding |
| advanced-database-cleaner | closed — no eligible finding |
| advanced-import | closed — no eligible finding |
| advanced-media-offloader | closed — no eligible finding |
| apply-online | closed — no eligible finding |
| arconix-faq | closed — no eligible finding |
| atum-stock-manager-for-woocommerce | closed — no eligible finding |
| auto-post-thumbnail | closed — no eligible finding |
| automatic-translations-for-polylang | closed — no eligible finding |
| automatic-translator-addon-for-loco-translate | closed — no eligible finding |
| awesome-support | closed — finding(s) recorded (INELIGIBLE), details local-only |
| backup-backup | closed — no eligible finding |
| backuply | closed — no eligible finding |
| backupwordpress | closed — no eligible finding |
| backwpup | closed — no eligible finding |
| beautiful-and-responsive-cookie-consent | closed — no eligible finding |
| bit-social | closed — no eligible finding |
| bogo | closed — finding(s) recorded (HOLD), details local-only |
| brave-popup-builder | closed — no eligible finding |
| button-contact-vr | closed — no eligible finding |
| buttonizer-multifunctional-button | closed — no eligible finding |
| canvas | closed — finding(s) recorded (HOLD), details local-only |
| captcha-for-contact-form-7 | closed — no eligible finding |
| carousel-block | closed — no eligible finding |
| category-ajax-filter | closed — no eligible finding |
| catfolders | closed — no eligible finding |
| cf7-cost-calculator-price-calculation | closed — no eligible finding |
| cf7-submissions | closed — no eligible finding |
| clever-fox | closed — no eligible finding |
| cmp-coming-soon-maintenance | closed — no eligible finding |
| comments-plus | closed — no eligible finding |
| companion-auto-update | closed — no eligible finding |
| compressx | closed — no eligible finding |
| conditional-payments-for-woocommerce | closed — no eligible finding |
| contact-form-to-email | closed — no eligible finding |
| contact-forms-anti-spam | closed — no eligible finding |
| content-control | closed — finding(s) recorded (VDP_ONLY), details local-only |
| cookiez | closed — no eligible finding |
| cool-timeline | closed — no eligible finding |
| cost-calculator-builder | closed — no eligible finding |
| custom-order-statuses-woocommerce | closed 2026-12-23 — no eligible finding; never-audited-lane quick-negative with dynamic confirmation (WooCommerce parent, egress mitigated): 12/12 REST routes manage_woocommerce-gated (role matrix + live 401/403/200 differential), vendor-component AJAX gates hold at subscriber tier (manage_options+nonce; nonce-only handler whose nonce is admin-screen-only), no nopriv/shortcode/admin_post/file-write/unserialize surface, wpdb reads all prepared; CSS-interpolation hardening note (actor-ineligible) |
| country-phone-field-contact-form-7 | status not recorded |
| currency-switcher-woocommerce | closed — no eligible finding |
| custom-404-pro | closed — no eligible finding |
| custom-codes | closed — no eligible finding |
| custom-order-numbers-for-woocommerce | closed — no eligible finding |
| customize-my-account-for-woocommerce | closed — no eligible finding |
| cyrlitera | closed — no eligible finding |
| data-tables-generator-by-supsystic | closed — no eligible finding |
| database-for-wpforms | closed — no eligible finding |
| debug-log-manager | closed — no eligible finding |
| default-featured-image | closed — no eligible finding |
| democracy-poll | closed — no eligible finding |
| disable-admin-notices | closed — no eligible finding |
| disable-author-archives | closed — no eligible finding |
| disable-emails | closed — no eligible finding |
| docket-cache | closed — no eligible finding |
| download-plugin | closed — no eligible finding |
| draw-attention | closed — no eligible finding |
| dynamic-month-year-into-posts | closed — no eligible finding |
| easy-demo-importer | closed — no eligible finding |
| easy-notification-bar | closed — no eligible finding |
| easy-paypal-donation | closed — no eligible finding |
| easy-product-bundles-for-woocommerce | closed — no eligible finding |
| easy-wp-smtp | closed — no eligible finding |
| echo-knowledge-base | closed — no eligible finding |
| enable-virtual-card-upload-vcardvcf | closed — no eligible finding |
| eps-301-redirects | closed — no eligible finding |
| erecht24 | closed — no eligible finding |
| events-manager | closed — no eligible finding |
| exmage-wp-image-links | closed — no eligible finding |
| export-all-urls | closed — no eligible finding |
| export-media-as-zip | closed — no eligible finding |
| fastdup | closed — no eligible finding |
| feed-them-social | closed 2026-12-22 — no eligible finding; static quick-negative (46 PHP files, no lab install), 7 hypotheses rejected; the vendor's 4.4.3 token-encryption IDOR fix verified in HEAD; one nonce-only AJAX handler closed in code — its writes pass an edit_posts gate (Contributor+ actor, out of scope); nopriv pagination handler renders only public feed output behind a page-minted nonce |
| file-manager | closed — no eligible finding |
| file-manager-advanced | reopened — review pending (details local-only) |
| filebird-document-library | closed — no eligible finding |
| fileorganizer | closed — no eligible finding |
| filter-everything | closed — no eligible finding |
| flexible-shipping | closed — no eligible finding |
| fluent-booking | closed — no eligible finding |
| fluent-crm | closed — no eligible finding |
| fluent-smtp | closed — no eligible finding |
| fluent-support | closed — no eligible finding |
| fluentforms-pdf | closed 2026-12-21 — no eligible finding; public PDF-download endpoint token-gated (authenticated encryption), remaining classes VDP-only/excluded |
| folders | closed — no eligible finding |
| food-and-drink-menu | closed 2026-12-23 — no eligible finding; quick-negative with live dynamic confirmation (advisory-history lane, 369 PHP files, lab install + egress mitigation): free build is an entitlement shell for the paid FSP Premium Helper — ordering/payment/table/import/export handlers gated by can_execute() and by implementation classes absent from the free archive; historical advisories belong to the pre-shell architecture; anonymous probes all refused live (cart/order 403 suspended, stripe 400, table-context nonce -1, details 404, price twin dead pointer); walkthrough AJAX nonce+edit_posts with the nonce minted only on a manage_options screen; REST limited to get-only structured fields with password guards |
| forget-spam-comment | closed — no eligible finding |
| form-vibes | closed — no eligible finding |
| gallery-block-lightbox | closed — no eligible finding |
| gd-bbpress-attachments | closed — no eligible finding |
| genesis-portfolio-pro | closed — no eligible finding |
| gmap-block | closed — no eligible finding |
| gn-publisher | closed — no eligible finding |
| google-captcha | closed — finding(s) recorded (HOLD), details local-only |
| google-maps-widget | closed — no eligible finding |
| gosmtp | closed — no eligible finding |
| groups | closed — no eligible finding |
| guest-author | closed — no eligible finding |
| gutena-accordion | closed — no eligible finding |
| gutenslider | closed — no eligible finding |
| gwolle-gb | closed — no eligible finding |
| h5p | closed — no eligible finding |
| handl-utm-grabber | closed — no eligible finding |
| happyforms | closed — no eligible finding |
| heartbeat-control | closed — no eligible finding |
| hivepress | closed — finding(s) recorded (INELIGIBLE), details local-only |
| html-sitemap | closed — finding(s) recorded (INELIGIBLE), details local-only |
| ht-slider-for-elementor | closed 2026-12-21 — no eligible finding; static quick-negative (19 files, no lab install), 7 hypotheses rejected; nopriv template-import handler closed by its own nonce+manage_options gate; CSRF-activation handler now nonce+install_plugins; render repeater fields fully wp_kses_post (prior 1.6.6/1.7.5 XSS class) |
| hyve-lite | closed — no eligible finding |
| image-converter-webp | closed — no eligible finding |
| imagemagick-engine | closed — no eligible finding |
| instant-images | closed — no eligible finding |
| intelly-countdown | closed — no eligible finding |
| interactive-3d-flipbook-powered-physics-engine | closed — no eligible finding |
| internal-linking-of-related-contents | closed — finding(s) recorded (INELIGIBLE), details local-only |
| ip2location-redirection | closed — finding(s) recorded (UNKNOWN), details local-only |
| italy-cookie-choices | closed — no eligible finding |
| jf3-maintenance-mode | closed — no eligible finding |
| jobwp | closed — no eligible finding |
| jotform-ai-chatbot | closed — no eligible finding |
| koko-analytics | closed — no eligible finding |
| lazy-blocks | closed — finding(s) recorded (INELIGIBLE), details local-only |
| lead-form-builder | closed — no eligible finding |
| learnpress-import-export | closed — no eligible finding |
| license-manager-for-woocommerce | closed — no eligible finding |
| live-sales-notifications-for-woocommerce | closed — no eligible finding |
| log-emails | closed — no eligible finding |
| login-as-user | closed — no eligible finding |
| majestic-support | closed — no eligible finding |
| manage-notification-emails | status not recorded |
| mappress-google-maps-for-wordpress | closed — no eligible finding |
| master-addons | closed — no eligible finding |
| mcp-adapter | closed — no eligible finding |
| media-cleaner | closed — no eligible finding |
| media-file-renamer | closed — no eligible finding |
| metronet-profile-picture | closed — no eligible finding |
| missed-scheduled-posts-publisher | closed — no eligible finding |
| modern-footnotes | closed — no eligible finding |
| mp-timetable | closed — no eligible finding |
| motopress-hotel-booking-lite | closed 2026-12-22 — no eligible finding; static quick-negative, 7 hypotheses rejected (client-amount payment class VDP-only without a program; admin-configured IPN precondition; notes lineage re-gated; REST caps admin+staff-roles only; 51 raw query sites prepared; XSS render sites escaped, unescaped echoes self-record only) |
| music-player-for-elementor | closed — no eligible finding |
| myagileprivacy | closed — no eligible finding |
| mystickyelements | closed — no eligible finding |
| nav-menu-roles | closed — no eligible finding |
| new-user-approve | closed — no eligible finding |
| newsletter-block-by-gutena | closed — no eligible finding |
| ninjascanner | closed 2026-12-21 — no eligible finding; anonymous scan-worker entry key-gated fail-closed (CSPRNG key, 10-min window); Apache-only artifact rule recorded as vendor note (excluded class) |
| notes | closed — no eligible finding |
| ns-cloner-site-copier | closed — no eligible finding |
| ocean-product-sharing | closed 2026-12-23 — no eligible finding; static triage closure (6 PHP files, no lab install): zero request-input surface — no AJAX/REST/admin-post, no superglobal reads, no sinks or writes; render template fully escaped (esc_url with mailto allowlist, esc_attr/esc_html, rawurlencode before add_query_arg); administrator-only unsanitized head-CSS concatenation = hardening note |
| ollie-menu-designer | closed — no eligible finding |
| open-user-map | closed — no eligible finding |
| paypal-donations | closed — no eligible finding |
| pdf-embed | closed — no eligible finding |
| pdf-embed-block | closed 2026-12-21 — no eligible finding |
| pdf-embedder | closed — no eligible finding |
| permalink-manager | closed — no eligible finding |
| peters-login-redirect | closed — no eligible finding |
| poll-maker | closed — finding(s) recorded (HOLD/INELIGIBLE), details local-only |
| post-smtp | closed — no eligible finding |
| post-views-counter | closed — no eligible finding |
| power-coupons | closed — no eligible finding |
| powerkit | closed — no eligible finding |
| pretty-link | closed — no eligible finding |
| print-invoices-packing-slip-labels-for-woocommerce | closed — no eligible finding |
| print-my-blog | closed — no eligible finding |
| product-enquiry-for-woocommerce | closed — no eligible finding |
| product-variations-swatches-for-woocommerce | closed — no eligible finding |
| pw-woocommerce-gift-cards | closed — no eligible finding |
| pz-linkcard | closed — no eligible finding |
| qode-wishlist-for-woocommerce | closed — finding(s) recorded (HOLD), details local-only |
| quick-adsense | closed — no eligible finding |
| rafflepress | closed — no eligible finding |
| real-time-auto-find-and-replace | closed — finding(s) recorded (HOLD), details local-only |
| regenerate-thumbnails-advanced | closed — no eligible finding |
| registrations-for-the-events-calendar | closed — no eligible finding |
| related-posts-thumbnails | closed — no eligible finding |
| responsive-accordion-and-collapse | closed — no eligible finding |
| reviews-feed | closed — no eligible finding |
| robin-image-optimizer | closed — no eligible finding |
| rox-dynamic-cpt-fields-engine | closed — finding(s) recorded (INELIGIBLE), details local-only |
| royal-backup-reset | closed — no eligible finding |
| royal-mcp | closed — no eligible finding |
| safe-redirect-manager | closed — no eligible finding |
| security-malware-firewall | closed — no eligible finding |
| selection-lite | closed — no eligible finding |
| send-emails-with-mandrill | closed — no eligible finding |
| send-users-email | closed — no eligible finding |
| sender-net-automated-emails | closed — no eligible finding |
| sendwp | closed — no eligible finding |
| seo-simple-pack | closed — no eligible finding |
| server-side-cache-autopurge | closed — no eligible finding |
| shared-files | closed — no eligible finding |
| shipping-simulator-for-woocommerce | closed — no eligible finding |
| simple-job-board | closed — no eligible finding |
| simple-link-directory | closed — no eligible finding |
| simple-sitemap | closed — no eligible finding |
| simple-social-icons | closed — no eligible finding |
| simple-user-avatar | closed — no eligible finding |
| simpletoc | closed — finding(s) recorded (INELIGIBLE), details local-only |
| slicewp | closed 2026-12-21 — no eligible finding; 9 hypotheses rejected statically; per-object affiliate ownership checks verified in code; wp_redirect hardening note |
| simply-static | closed — finding(s) recorded (INELIGIBLE), details local-only |
| simplybook | closed — no eligible finding |
| slim-maintenance-mode | closed — finding(s) recorded (HOLD), details local-only |
| smooth-back-to-top-button | closed — no eligible finding |
| snow-monkey-forms | closed — no eligible finding |
| social-icons-widget-by-wpzoom | closed — no eligible finding |
| social-sharing-block | closed — no eligible finding |
| socialsnap | closed 2026-12-23 — no eligible finding; static quick-negative closure (53 PHP files, no lab install: no accepted-class surface — visitor-reachable writes are integrity-class share/like counters with allowlisted key namespaces, zero unserialize, prepared SQL, admin-gated settings; census under-count vs literal grep noted as instrument limit) |
| soro-seo | closed — no eligible finding |
| ssl-insecure-content-fixer | closed — no eligible finding |
| statify | closed — no eligible finding |
| super-testimonial | closed — no eligible finding |
| surveyx-builder | closed — no eligible finding |
| tablesome | closed — no eligible finding |
| team-builder | closed — no eligible finding |
| temporary-login | closed — no eligible finding |
| testimonial-widgets | closed — finding(s) recorded (HOLD), details local-only |
| the-post-grid | closed — no eligible finding |
| theme-my-login | closed — no eligible finding |
| tmp-t215-unpack | status not recorded |
| tranzly | closed — no eligible finding |
| tuxedo-big-file-uploads | closed — no eligible finding |
| ultimate-faqs | closed — no eligible finding |
| update-urls | closed — no eligible finding |
| username-changer | closed 2026-12-22 — no eligible finding; live lab quick-negative (15 PHP files, single AJAX surface): anonymous probes 0/400, subscriber with own valid nonce denied on rename-other and rename-self (allowed_roles defaults empty), administrator positive control succeeded; hardcoded dev/test Pro license key sits in a never-loaded class — vendor code-hygiene note (dead code, admin-gated downstream) |
| updraftplus | closed — no eligible finding |
| user-submitted-posts | closed — no eligible finding |
| varnish-http-purge | closed — no eligible finding |
| visa-acceptance-solutions | closed — finding(s) recorded (HOLD), details local-only |
| wc-quantity-plus-minus-button | status not recorded |
| wcboost-products-compare | closed 2026-12-21 — no eligible finding; static quick-negative (22 files), 7 hypotheses rejected; login-merge pivot closed by server-side session binding + publish-validated items; render gates exclude non-public products (hardening notes 3) |
| weather-effect | closed — no eligible finding |
| website-article-monetization-by-magenet | closed — no eligible finding |
| wedevs-project-manager | reopened — review pending (details local-only) |
| weight-based-shipping-for-woocommerce | closed — no eligible finding |
| widget-importer-exporter | closed — no eligible finding |
| wk-google-analytics | closed — no eligible finding |
| wonderplugin-pdf-embed | closed — no eligible finding |
| woo-cart-all-in-one | closed — no eligible finding |
| woo-custom-stock-status | closed — no eligible finding |
| woo-force-authentification-before-checkout | closed — no eligible finding |
| woo-orders-tracking | closed — no eligible finding |
| woo-permalink-manager | closed — no eligible finding |
| woo-rfq-for-woocommerce | closed — no eligible finding |
| woo-usps-simple-shipping | closed — no eligible finding |
| woocommerce-auto-added-coupons | closed — no eligible finding |
| woocommerce-exporter | closed — no eligible finding |
| woocommerce-sendinblue-newsletter-subscription | closed — no eligible finding |
| wp-accessibility | closed — finding(s) recorded (HOLD), details local-only |
| wp-clone-by-wp-academy | closed — no eligible finding |
| wp-customer-reviews | closed — no eligible finding |
| wp-dbmanager | closed — no eligible finding |
| wp-duplicate-page | closed — no eligible finding |
| wp-event-manager | closed — no eligible finding |
| wp-events-manager | closed — no eligible finding |
| wp-file-manager | closed — no eligible finding |
| wp-google-places-review-slider | status not recorded |
| wp-htaccess-editor | closed — no eligible finding |
| wp-import-export-lite | closed — no eligible finding |
| wp-letsencrypt-ssl | closed — no eligible finding |
| wp-menu-icons | closed — no eligible finding |
| wp-migrate-db | closed — no eligible finding |
| wp-rest-api-authentication | closed — no eligible finding |
| wp-scss | closed — no eligible finding |
| wp-simple-booking-calendar | closed — no eligible finding |
| wp-store-locator | closed — no eligible finding |
| wp-ultimate-exporter | closed — no eligible finding |
| wp-ultimate-review | closed — no eligible finding |
| wp-user-avatars | closed — no eligible finding |
| wp-webhooks | closed — no eligible finding |
| wp101 | closed — no eligible finding |
| wpb-accordion-menu-or-category | closed — no eligible finding |
| wpb-popup-for-contact-form-7 | closed — no eligible finding |
| wpzoom-forms | closed — finding(s) recorded (VDP_ONLY), details local-only |
| wpzoom-portfolio | closed — finding(s) recorded (HOLD/INELIGIBLE), details local-only |
| xcloner-backup-and-restore | closed 2026-12-22 — no eligible finding; static triage closure (46 first-party PHP files, no lab install: zero visitor/Subscriber surface), 5 hypotheses rejected at triage clauses (disclosure-class artifact exposure = VDP-only with no program; remaining sinks administrator-gated); census-excludes-lib limitation and delegated-gate-helper pattern recorded as generic lessons |
| xml-sitemap-generator-for-google | closed — no eligible finding |
| xo-featured-image-tools | closed — no eligible finding |
| yith-woocommerce-affiliates | closed — no eligible finding |
| yop-poll | closed — no eligible finding |
| youzify | closed — no eligible finding |
| zero-bs-crm | closed 2026-12-23 — no eligible finding |