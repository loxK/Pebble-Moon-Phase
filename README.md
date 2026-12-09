<div align="center">

# 🌙 Moon Phase

**See the Moon exactly as it looks in the sky tonight, right on your wrist.**

[![Pebble App Store](https://img.shields.io/badge/Pebble_App_Store-Moon_Phase-4b6cb7)](https://apps.repebble.com/86a2d34ade9646dfb84d51af)
[![Latest release](https://img.shields.io/github/v/release/loxK/Pebble-Moon-Phase?sort=semver&color=2ea44f)](https://github.com/loxK/Pebble-Moon-Phase/releases/latest)
[![Download .pbw](https://img.shields.io/badge/download-.pbw-2ea44f)](https://github.com/loxK/Pebble-Moon-Phase/releases/latest/download/moon-phase.pbw)
[![Build](https://github.com/loxK/Pebble-Moon-Phase/actions/workflows/build.yml/badge.svg)](https://github.com/loxK/Pebble-Moon-Phase/actions/workflows/build.yml)
[![License: AGPL-3.0-or-later](https://img.shields.io/badge/license-AGPL--3.0--or--later-blue)](LICENSE)

<img src="assets/screenshots/emery_anim.gif" width="200" alt="Moon Phase: the Moon sweeps in at launch, then the next phase card slides up">

</div>

Moon Phase draws the real illuminated shape, oriented for your hemisphere, then tells you what's next and when. Everything on screen is computed on the watch.

## Get it

- 📲 **[Install from the Pebble App Store](https://apps.repebble.com/86a2d34ade9646dfb84d51af)**, the easy way.
- ⬇️ Or grab the latest **[`moon-phase.pbw`](https://github.com/loxK/Pebble-Moon-Phase/releases/latest/download/moon-phase.pbw)** and sideload it.
- 📝 What changed in each version: [`CHANGELOG.md`](CHANGELOG.md).

## Features

- 🌒 **The real Moon**: tonight's phase, lit exactly like the sky above you.
- 📜 **What's coming**: slide through the next phases, each with its date and time.
- 📏 **How far away**: a distance gauge, with supermoons called out.
- 🔭 **The Moon right now**: press **SELECT** for its distance, the next perigee and apogee, its path in your sky and the next lunar eclipse.
- 🌘 **Lunar eclipses**: total and partial eclipses named, timed, with how much of the Moon is covered.
- 🗓️ **In your Timeline**: phases, eclipses, perigees, apogees and node passages as pins.
- 🌍 **Seven languages, both hemispheres**, accurate to the second, works offline.
- 🧩 **A plugin** lets other watchfaces and apps read the Moon (Pebble mobile app 2.0), [described below](#plugin-for-watchfaces-and-apps).

The cards on **SELECT** are not available on the original Pebble and Pebble Steel, which lack the memory for them.

## Screenshots

<div align="center">
<img src="assets/screenshots/flint_main.png" width="180" alt="Black & white display">
&nbsp;&nbsp;
<img src="assets/screenshots/emery_main.png" width="180" alt="Pebble Time 2">
&nbsp;&nbsp;
<img src="assets/screenshots/gabbro_main.png" width="180" alt="Round display">

<sub>Black &amp; white · Pebble Time 2 · round: one app, every Pebble.</sub>

<br><br>

<img src="assets/screenshots/basalt_card.png" width="180" alt="The next phase card, with its date and time">
&nbsp;&nbsp;
<img src="assets/screenshots/emery_crescent.png" width="180" alt="A young crescent, the Moon approaching">
&nbsp;&nbsp;
<img src="assets/screenshots/chalk_card.png" width="180" alt="A phase card on a round display">

<sub>Slide through the phases, each with its date and time; the gauge tracks the distance.</sub>

<br><br>

<img src="assets/screenshots/emery_detail.png" width="180" alt="The Moon now: its distance and where it is heading">
&nbsp;&nbsp;
<img src="assets/screenshots/basalt_eclipse.png" width="180" alt="The next lunar eclipse, with its date and how much of the Moon is covered">
&nbsp;&nbsp;
<img src="assets/screenshots/gabbro_eclipse.png" width="180" alt="The next lunar eclipse on a round display">

<sub>Press SELECT for the Moon right now: its distance, its coming perigee and apogee, the next eclipse.</sub>

</div>

## Plugin for watchfaces and apps

Moon Phase ships a phone-side plugin, so any watchface or app can show the Moon without computing it. Once Moon Phase is installed, subscribe from PebbleKit JS; no permission is needed.

```js
Pebble.subscribeToSource({
  category: 'moon',
  item: 'now',
  onData: function (envelope) {
    var moon = envelope.instances[0].properties;
    console.log(moon.waxing.shortText.text + ', ' + moon.distance.shortText.text);
  },
});
```

**`moon/now`**: the Moon at this moment, one instance, read every 15 minutes.

| Property | Shapes | Value |
|---|---|---|
| `waxing` | `boolean`, `shortText` | Whether the lit part grows ("Waxing", "Waning"). |
| `lunation` | `numericValue` | Position in the lunation, from 0 (new) through 0.5 (full) to 1. |
| `age` | `numericValue` | Days since the last new moon. |
| `distance` | `numericValue`, `shortText` | Earth-Moon distance in km, and in words ("Far"). |
| `approaching` | `boolean`, `shortText` | Whether the Moon is coming closer ("Toward perigee"). |
| `ascending` | `boolean`, `shortText` | Whether the Moon passes higher in the sky each day ("Ascending"), for the hemisphere of the phone. |
| `next_phase` | `shortText`, `timestamp` | The next principal phase, its name and time (seconds). |

**`moon/event`**: what comes over the next 30 days, soonest first, then the next lunar eclipse however far, read every hour. Each instance has a `kind`, a `name` and a `time`; phases, perigees and apogees add a `distance`, eclipses a `shadow`.

| Property | Shapes | Value |
|---|---|---|
| `kind` | `longText` | `new_moon`, `first_quarter`, `full_moon`, `last_quarter`, `perigee`, `apogee`, `ascending_node`, `descending_node`, `highest`, `lowest` or `lunar_eclipse`. |
| `name` | `shortText` | The event in words ("Full Moon", "Supermoon", "Partial eclipse"). |
| `time` | `timestamp`, `shortText`, `longText` | Its time in seconds, its time of day, and its full date. |
| `distance` | `numericValue`, `shortText` | As in `moon/now`, at that instant. |
| `shadow` | `numericValue`, `shortText` | Share of the Moon's diameter in the Earth's shadow, in percent. |

Texts follow the language of the phone. The hemisphere and the 12 or 24-hour clock are those Moon Phase last stored, so open the app once after installing it.

## Build from source

```sh
pebble build
pebble install --emulator emery      # try it in the emulator
pebble install --phone <ip>          # install to your watch
```

Press **DOWN** and **UP** to move between the upcoming phases; on a touch screen, swipe up and down. Long‑press **SELECT** to flip the hemisphere by hand, when the phone cannot tell it: touch has no long press, so that one needs the button.

## Download & verify

Every [release](https://github.com/loxK/Pebble-Moon-Phase/releases/latest) ships the compiled `moon-phase.pbw` together with its **SHA-256** (`moon-phase.pbw.sha256`). It's the same build that's published to the Pebble App Store, so you can confirm the file you got is authentic and untampered:

```sh
sha256sum -c moon-phase.pbw.sha256        # -> moon-phase.pbw: OK
```

The checksum is also printed in each release's notes. Releases after 1.2.0 also carry a build provenance attestation signed by GitHub, which ties the file to the workflow run and the commit that produced it:

```sh
gh attestation verify moon-phase.pbw --repo loxK/Pebble-Moon-Phase
```

## Releases

Every push to `main` and every pull request builds the watchapp. Pushing a tag `vX.Y.Z` builds it again, attests its provenance and publishes a GitHub release with the `.pbw`, its checksum and the matching section of [`CHANGELOG.md`](CHANGELOG.md). The tag has to match the version in `package.json`, and the changelog needs a `## X.Y.Z` section. That `.pbw` is the one published on the Pebble App Store.

## License

Copyright © 2026 Laurent Dinclaux &lt;laurent@knc.nc&gt;

Released under the **GNU Affero General Public License v3.0 or later** (AGPL‑3.0‑or‑later). See [`LICENSE`](LICENSE).

---

Built with 🥥 and ☕ by Lox — Kanaky-New Caledonia 🇳🇨
