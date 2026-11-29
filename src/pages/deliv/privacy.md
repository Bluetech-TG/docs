---
layout: ../../layouts/Legal.astro
title: Privacy Policy — Deliv
project: Deliv
published: September 16, 2026
updated: November 24, 2026
description: Privacy Policy for the Deliv mobile application by Bluetech TG.
---

## About Us

Deliv is a mobile application published by **Bluetech TG**, built for independent couriers, merchants, and delivery fleets to organize routes, packages, and finances.  
Contact: **bluetechtg@gmail.com**.

## What Deliv Does NOT Do

- Deliv **does not require a Deliv user account** (no app-specific username or password). Only optional Google Drive cloud backup uses your own Google account.
- Deliv **operates no central application backend**: there is no remote database owned by Bluetech TG that receives or stores your packages, clients, or finances.
- Deliv **contains no advertisements** and **never sells any data**.
- Deliv **does not track your continuous background location**: GPS location is only requested when you explicitly tap the location button to fill in an address or calculate a route.

## Data You Enter

All information entered into Deliv (names and phone numbers of clients, merchants, and couriers, addresses, GPS coordinates, financial amounts — earnings, expenses, day closings, savings, settlements — notes, package photos, delivery proofs, and voice notes) is stored **locally on your device** in a private SQLite database and local app storage.

This information never leaves your device unless **you** explicitly choose to:
- share it via your phone's native share sheet (e.g., sending a PDF or image statement, WhatsApp message template, peer-to-peer dispatch HTTPS/deep link, or QR code);
- export it locally (JSON or Excel spreadsheet file);
- enable optional cloud backup to your own Google Drive.

If you uninstall the application or tap "Reset database" in Settings, local data is permanently erased from your device.

## Local Security (PIN & Biometrics)

If you enable security lock in Settings:
- **4-digit PIN**: your PIN is never stored in plaintext. It is hashed locally using salted SHA-256 with a unique random salt and stored inside your device's encrypted hardware keystore (`expo-secure-store` / Android Keystore / iOS Keychain).
- **Biometrics (Fingerprint / Face ID)**: biometric verification is handled strictly on-device by the operating system (Android / iOS) via `expo-local-authentication`. Deliv only receives a pass/fail result and never accesses or stores biometric data.

## Optional Cloud Backup (Google Drive)

If you choose to enable Google Drive backup in Settings, Deliv asks you to sign in to your Google account via Google Sign-In / OAuth 2.0 with the following permissions:
- **Basic Google profile (`email`, `profile`)**: to display your Google name, email address, and profile picture in the backup settings card (stored locally on your device).
- **`drive.appdata`**: to save and restore a backup snapshot (`deliv_backup_latest.json`) inside the private `appDataFolder` of **your own Google Drive account**.

This application folder is isolated: only your account and Deliv on your device can access it. Bluetech TG has no access to your Google account or backups.

## External Services Used

Deliv communicates with the following external services exclusively to deliver core features and stability:

- **Route Optimization (OSRM, `router.project-osrm.org`)**: when you ask Deliv to calculate the optimal delivery sequence, stop coordinates (latitude and longitude only — no customer names or phone numbers) are sent over HTTPS to calculate distances and durations. When offline or unavailable, Deliv falls back to local Haversine estimation.
- **Short Google Maps Link Resolution & Geocoding (`maps.app.goo.gl`, Photon / OpenStreetMap `photon.komoot.io`)**: when you paste a shortened maps link or place name, Deliv follows the redirect or queries Photon over HTTPS to extract coordinates without sending customer names or phone numbers.
- **Crash Reporting (Sentry, `sentry.io`)**: Deliv integrates `@sentry/react-native` (configured with `sendDefaultPii: false`) to collect technical crash traces and error diagnostics (error message, stack trace, app version) without including your business or client entries.
- **Anonymous Usage Analytics (PostHog, `us.i.posthog.com`)**: when the PostHog API key is configured in a production build, the `posthog-react-native` SDK sends anonymous product usage events (app lifecycle, screen paths stripped of record IDs and query strings, and aggregated workflow events such as tour creation, parcel delivery, WhatsApp outreach, or day closing) tied to a locally generated random ID, with touch-label autocapture and session replay disabled and without customer names, phone numbers, or monetary amounts.
- **Over-The-Air Updates (Expo, `u.expo.dev`)**: Deliv checks and downloads application updates via Expo Updates infrastructure.
- **Third-Party Apps Opened on Request**: Google Maps, Waze, Apple Maps (GPS navigation) and WhatsApp (`wa.me`, sharing messages or dispatches).

## Device Permissions

- **Location (GPS)**: used to quickly fill in your current position for a package or pickup point without pasting a link. Optional — you can always paste a Google Maps link or Plus Code manually.
- **Camera**: used to scan barcodes and QR codes (package import, peer-to-peer dispatch) and take parcel or delivery proof photos. Optional.
- **Photos / Gallery**: used to attach an existing photo to a package. Optional.
- **Microphone**: used to record short voice notes attached to packages (stored locally on your device). Optional.
- **Notifications**: used for an optional local end-of-day reminder configured in Settings.
- **Biometrics / Face ID**: used only if you enable fingerprint or facial unlock in Settings. Optional.

You can deny or revoke any of these permissions at any time through your device settings; the app remains functional for its remaining capabilities.

## Children's Privacy

Deliv is a professional tool built for adult delivery drivers, merchants, and logistics teams; it is not intended for children and does not knowingly collect data from children.

## Changes to this Policy

If this policy changes, the update date at the top of this page will be revised. The governing version is the one published online at this URL.

## Contact

For any questions about this privacy policy or your data: **bluetechtg@gmail.com**.
