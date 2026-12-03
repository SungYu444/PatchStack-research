<?php
/**
 * Plugin Name: Lab Determinism
 * Description: Research-lab must-use plugin. Disables WordPress core's automatic update checks and scheduler writes so that (a) a reset restores a byte-identical database, (b) page loads never trigger outbound requests to api.wordpress.org. Deliberately installed by lab/ctl.sh — remove for research that specifically targets update-check code paths.
 * Version: 1.0.0
 * Author: Research lab
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

// Never let core schedule or run update checks.
add_action(
	'init',
	function () {
		remove_action( 'admin_init', '_maybe_update_core' );
		remove_action( 'admin_init', '_maybe_update_plugins' );
		remove_action( 'admin_init', '_maybe_update_themes' );
		remove_action( 'load-plugins.php', 'wp_update_plugins' );
		remove_action( 'load-themes.php', 'wp_update_themes' );
		remove_action( 'load-update-core.php', '_maybe_update_core' );
		remove_action( 'load-update.php', 'wp_update_plugins' );
		remove_action( 'load-update.php', 'wp_update_themes' );
		remove_action( 'init', 'wp_schedule_update_checks' );
	},
	1
);

// If anything still asks for the update transients, answer from memory (no DB write, no HTTP).
$lab_stub = static function ( $pre ) {
	if ( false !== $pre ) {
		return $pre;
	}
	$obj = new stdClass();
	$obj->last_checked = PHP_INT_MAX >> 1;   // far in the future → "checked recently"
	$obj->response     = array();
	$obj->translations = array();
	$obj->no_update    = array();
	return $obj;
};
add_filter( 'pre_site_transient_update_plugins', $lab_stub );
add_filter( 'pre_site_transient_update_themes', $lab_stub );
add_filter( 'pre_site_transient_update_core', $lab_stub );