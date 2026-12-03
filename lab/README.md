# Lab

Non-secret controller scripts and templates for the isolated WordPress research lab.

- `ctl.sh` — lab controller: services, installs, snapshots, verified restores, listener audit.
  Generates all credentials at runtime into a mode-600 file; never prints secrets.
- `router.php` — built-in-server router with a realpath docroot guard.
- `templates/` — must-use plugins and service configuration templates (loopback-only).

This directory contains no credentials, no host-identifying information, and no target data.
It is documentation of a generic, reusable lab design.
