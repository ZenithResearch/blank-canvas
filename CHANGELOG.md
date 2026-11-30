# Changelog

All notable changes to this project are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)

## [Unreleased]

### Changed

- Show a photographed portrait canvas in the app icon so the woven fabric and stretcher depth read at a glance.
- Replaced the app icon with a subtle white perforated canvas — the Dock icon and public mark now use the same artwork.
- Validate the notarization ticket and Gatekeeper assessment before packaging — a Developer ID download can advertise notarization after the checks pass.

### Fixed

- Strip local build paths from packaged executables and include the ad-hoc installation notice only in ad-hoc release metadata.
- Report missing hosted signing configuration explicitly — an empty certificate or notarization setting fails before import.
