<div align="center">

<img src="assets/kuroshio-logo.svg" width="84" height="84" alt="Kuroshio Logo" />

# KUROSHIO
**`koo-roh-SHEE-oh`**

*Fast. Unseen. Always moving.*  
A local-first, zero-ad traffic camera & road awareness companion for Android.

[![Platform](https://img.shields.io/badge/Android-8.0%2B-0B0D12?style=flat-square&logo=android&logoColor=white)](https://github.com/KuroshioLabsCo/kuroshio/releases/latest)
[![GPS sharing](https://img.shields.io/badge/GPS%20Sharing-Off%20by%20Default-0B0D12?style=flat-square)](docs/privacy-policy.html)
[![Coverage](https://img.shields.io/badge/Coverage-SF%20Bay%20Area-0B0D12?style=flat-square)](#coverage)

[**⬇ Download Latest APK**](https://github.com/KuroshioLabsCo/kuroshio/releases/latest) · [**App Preview**](#interface-preview) · [**Install Guide**](#installation) · [**FAQ**](#faq) · [**Privacy Policy**](docs/privacy-policy.html) · [**Terms**](docs/terms-of-use.html)

</div>

---

## What Is Kuroshio?

Most road-alert apps are packed with ads, telemetry, or noisy false alarms triggered by cameras facing the opposite lane or sitting on an adjacent side street.

**Kuroshio** is a minimalist, high-craft background companion built for drivers who already use **Google Maps**, **Waze**, **Metrolist**, **YouTube Music**, or **Spotify**. You turn it on, put it in the background, and forget it exists until you actually approach a camera or saved spot on *your* road and *your* direction of travel.

<p align="center">
  <img src="assets/kuroshio-workflow.svg" alt="How Kuroshio works on-device" width="100%" />
</p>

---

## Interface Preview

<table>
  <tr>
    <td align="center" width="25%">
      <img src="assets/screenshots/01-drive.png" alt="Kuroshio Drive Cockpit" width="210" /><br/>
      <sub><b>Drive Cockpit</b><br/>Live speed, active alert card &amp; 1-tap Mark Spot</sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenshots/02-map.png" alt="Bay Area Camera Map" width="210" /><br/>
      <sub><b>Bay Area Map</b><br/>Verified speed, red-light &amp; inactive layers</sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenshots/03-spots.png" alt="My Spots and Community Pool" width="210" /><br/>
      <sub><b>My Spots &amp; Pool</b><br/>Private by default, opt-in anonymous sharing</sub>
    </td>
    <td align="center" width="25%">
      <img src="assets/screenshots/04-settings.png" alt="Audio and Cockpit Settings" width="210" /><br/>
      <sub><b>Audio &amp; Themes</b><br/>12 voice languages, audio focus &amp; 6 themes</sub>
    </td>
  </tr>
</table>

---

## Core Features

| Area | What You Get |
| --- | --- |
| **Direction-Aware Alerts** | Filters by heading, approach angle, and lateral offset so opposite-direction lanes and parallel streets stay quiet. |
| **Speed-Adaptive Lead Window** | Automatically scales warning distance with your speed (`12s / 18s / 25s / 35s`), with optional speed-buffer escalation (`+0 / +5 / +8 / +10 mph`) and *Only Alert When Speeding*. |
| **Audio-First Coexistence** | Independent alert volume slider, 12 voice languages, and your choice of **Lower Music**, **Pause Music**, or **Keep Same** alongside Maps, Metrolist, YouTube Music, or Spotify. |
| **Floating Mini-Gauge** | Optional draggable speed pill (`Small / Medium / Large`) that auto-floats over Google Maps or Waze when you switch apps. |
| **My Spots (Private by Default)** | Save personal awareness zones with 1 tap while driving (heading auto-logged, editable anytime to `NB / SB / EB / WB / Both Ways`). |
| **Community Pool (Opt-In)** | Share spots anonymously (personal nicknames and notes are never uploaded). Requires 2-driver proximity-verified confirmation for full voice alerts, supports soft chimes for pending spots, and gives contributors **instant retract** for all drivers at any time. |
| **Battery-Aware Adaptive GPS** | Runs in low-power Eco mode until you approach a camera corridor, with configurable auto-stop when parked (`10 / 15 / 30 min / Never`). |

---

## Installation

### 1. Download & Verify the Signed APK
1. Grab the latest `kuroshio-v….apk` and `SHA256SUMS.txt` from [**GitHub Releases**](https://github.com/KuroshioLabsCo/kuroshio/releases/latest).
2. *(Optional, recommended)* Verify integrity before installing:
   ```bash
   shasum -a 256 -c SHA256SUMS.txt
   ```
3. Open the APK on Android 8.0+ and allow *"Install unknown apps"* if prompted.
4. Grant **Location** (and **Notifications** on Android 13+) when Kuroshio starts.

---

## In the Car

Start Kuroshio on your phone before you drive. Voice alerts play through your car speakers alongside Google Maps, Waze, Android Auto and your music.

Kuroshio has no screen of its own in Android Auto. An earlier beta did, and it could keep your music from starting when the car connected, so it was removed.

---

## Coverage

- **Current Region:** SF Bay Area — **San Francisco, San José, Oakland, Fremont, Daly City, Newark, and Millbrae**.
- **Decommissioned Layer:** Toggleable on the map for transparency; never triggers audio alerts.
- **Database Updates:** Tap **Settings → Check for Camera Updates** anytime to pull the latest curated bundle.
- **Spot a Missing or Removed Camera?** Submit it inside the app via **Map → Report** or open a [Camera Report issue](.github/ISSUE_TEMPLATE/camera_report.md).

---

## FAQ

<details>
<summary><b>Does Kuroshio upload my GPS location or driving history?</b></summary>
<br/>
Not unless you choose to. All camera proximity, heading, and speed calculations run on your phone, and your full route never leaves it. If you turn on <b>Help improve alerts</b>, the app shares about 60 seconds of location and speed around each camera you pass or get an alert for, so we can check and fix alerts. If you opt in to the Community Pool, local proximity pass receipts stay on-device, expire automatically after 24 hours, and can be wiped anytime in <b>Settings → Community Data &amp; Privacy → Delete Data</b>.
</details>

<details>
<summary><b>Will Kuroshio pause or fight with Metrolist, YouTube Music, or Spotify?</b></summary>
<br/>
No. Your steering-wheel media controls stay with your music app. During a short spoken camera warning, Kuroshio follows your chosen Audio Focus setting (<i>Lower Music</i>, <i>Pause Music</i>, or <i>Keep Same</i>) and restores audio immediately afterward.
</details>

<details>
<summary><b>Why is it distributed via GitHub Releases instead of Google Play right now?</b></summary>
<br/>
Kuroshio is currently in fast-moving public beta for Bay Area drivers. Distributing signed APKs with published SHA-256 checksums lets early testers get updates immediately with zero ads or paywalls.
</details>

<details>
<summary><b>Why is the source code private?</b></summary>
<br/>
The curated camera dataset, ingestion tooling, and application source are maintained in a private repository to protect data integrity and prevent rebranded adware clones. This public repository is the official storefront for verified binary releases, documentation, issue tracking, and legal/privacy policies.
</details>

---

## The Name

> **KUROSHIO** *(koo-roh-SHEE-oh)*  
> Named after the powerful, high-velocity Pacific current that sweeps past the Philippines, Taiwan, and Japan toward the North American coast.  
> Fast. Unseen. Always moving. Built by an engineer who made that same crossing, designed to be your silent shield on the open road.

---

## Privacy, Legal & Disclaimer

Kuroshio is a supplementary driver awareness aid only and is never a substitute for attentive driving, posted speed limits, or traffic signals. Always obey local traffic laws.

- [Privacy Policy](docs/privacy-policy.html)
- [Terms of Use & Safety Disclaimer](docs/terms-of-use.html)
- [License](LICENSE)

© 2026 Kuroshio™. All rights reserved.
