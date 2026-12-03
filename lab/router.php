<?php
/**
 * Router for PHP's built-in web server (research lab only).
 *   - real file inside the docroot      → served by the built-in server
 *   - directory with an index.php       → that index.php (wp-admin/, wp-login dirs, …)
 *   - anything else                     → WordPress front controller
 * A realpath guard keeps every dispatch inside the docroot.
 */
$root = realpath($_SERVER['DOCUMENT_ROOT']);
$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
if ($root !== false && $path !== null && $path !== '/') {
	$file = realpath($root . $path);
	$in_root = ($file === $root) || strncmp($file, $root . DIRECTORY_SEPARATOR, strlen($root) + 1) === 0;
	if ($file !== false && $in_root) {
		if (is_file($file)) {
			return false;                       // static file or php file: let the server handle it
		}
		if (is_dir($file) && is_file($file . DIRECTORY_SEPARATOR . 'index.php')) {
			require $file . DIRECTORY_SEPARATOR . 'index.php';
			return true;
		}
	}
}
require $root . '/index.php';