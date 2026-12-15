# Changelog

https://keepachangelog.com/en/1.1.0/


## [Unreleased]

## 1.3

### Added
- NMEA settings section with a line ending option: CRLF (`\r\n`, default, per NMEA 0183) or LF (`\n`)
- Unit tests for NMEA sentence formatting and checksum calculation

### Fixed
- NMEA sentences are now terminated with CRLF (`0x0D 0x0A`) as required by NMEA 0183, instead of LF only. Fixes rejection by strict parsers such as NMEA Router

## 1.2

### Fixed
- Corrected the term 'CoG'
- Fixed crash (`EXC_BAD_ACCESS`) during automatic reconnect: connection setup and reconnect now run on the main thread, the previous `NWConnection` is cancelled before a new one is created, and only one reconnect is scheduled at a time, so a single connection is active


## 1.0

- First release
