# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed
- The .deb package enables and starts `faddnsc.service` on install and restarts it on upgrade.

### Deprecated

### Removed

### Fixed

### Security
- Updated url to 2.5.9 to fix RUSTSEC-2026-0592.

## [11.3.1] - 2026-11-05

### Security
- Updated TLS dependencies (rustls 0.23.46, rustls-webpki 0.103.16, webpki-roots 1.0.11) to fix advisories RUSTSEC-2026-0285, -0346, -0348, -0349, -0381 and -0382, including acceptance of distrusted intermediate certificates.
- Updated quick-xml to 0.42.0 (via plist 1.10.3, macOS only) to fix RUSTSEC-2026-0194 and -0195.
- Updated netdev to 0.47.0, which drops the unmaintained `paste` crate (RUSTSEC-2024-0436).

## [11.3.0] - 2026-05-28

### Changed
- Fast-retry interval (60s) is now used whenever no publicly-routable IP address is present, not only when no addresses are collected at all. Cuts post-boot DNS publish latency from up to `cfg.interval` (default 600s) to ~60s.

## [11.2.0] - 2026-05-07

### Changed
- HTTP send events are logged at `info` (matching the original Python client) so they appear at the default log level.

## [11.1.0] - 2026-05-07

### Fixed
- Default log level no longer slips to `debug`; defaults to `info` for both terminal and file sinks.

## [11.0.0] - 2026-05-06

### Added
- `--interval` CLI flag and `Interval=` ini key to configure the update interval.
- `-c` flag to specify a config file path; also search `~/.faddnsc.conf` before the system config.

### Changed
- Set a 60s global timeout on HTTP requests.
- More robust hostname detection.
- Fast-retry when no addresses are found or on HTTP error.
- Filter out unsuitable IPv6 addresses.
- Swap `local-ip-address` for `netdev`; restore `ether=` reporting.
- Bump Rust toolchain to 1.93.
- Update dependencies.

### Removed
- Drop production-server fallback; the server URL is now required.

## [10.1.0] - 2025-03-03

### Changed
- Don't exit on DNS update failure.
- More work on Debian packaging.

## [10.0.0] - 2025-01-02

First Rust release. Earlier Python-based versions (up to 3.2) are not included.

### Added
- Initial Rust rewrite.

### Changed
- Default log level set to `info`.
- Fixes for Linux systems.
- systemd service file fix.

---

**Note:** This changelog starts with the 10.x series (first Rust releases). Earlier Python-based versions (up to 3.2) are not included.
