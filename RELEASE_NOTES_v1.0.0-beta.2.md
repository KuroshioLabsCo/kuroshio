# Kuroshio `v1.0.0-beta.2`

A crash fix for `v1.0.0-beta.1`. Everyone on beta.1 should update.

## Fixed
- The app no longer closes on a camera or saved-spot alert, including during the synthetic Bay Area test drive.

## Installation & Verification
1. Download `kuroshio-v1.0.0-beta.2.apk` and `SHA256SUMS.txt` from [GitHub Releases](https://github.com/KuroshioLabsCo/kuroshio/releases/latest).
2. Verify the SHA-256 checksum:
   ```bash
   shasum -a 256 -c SHA256SUMS.txt
   ```
3. Install over beta.1. It is signed with the same key, so there is no need to uninstall.
