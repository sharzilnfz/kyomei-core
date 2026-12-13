# Kyōmei for macOS

[Original source](https://github.com/kakushindev/kyomei-core/tree/53a0984a0eb1d920ebc97f5b4c9a73eebf393f7c) · [Proposed source](https://github.com/sharzilnfz/kyomei-core/tree/c4f9ec421dd9d69c1b7c1fc7ba37b305254766c2) · [Download the interactive comparison](https://raw.githubusercontent.com/sharzilnfz/kyomei-core/review/macos-comparison/review.html) · [All timings](measurements.csv)

The R60i overview now fits the battery readout, listening modes, EQ, and quick controls into a 1000 × 720 window. Open either image at full size, or save the interactive HTML file and open it locally. It works offline.

| Original · 53a0984 | Proposed · c4f9ec4 |
| --- | --- |
| ![Original main window](before/r60i-main-light.png) | ![Proposed main window](after/r60i-main-light.png) |
| ![Original dark appearance](before/r60i-main-dark.png) | ![Proposed dark appearance](after/r60i-main-dark.png) |

## Performance

![Six workloads with independent time scales](timings.svg)

The [20-workload CSV](measurements.csv) includes the range of run medians. [Raw output](results) includes the per-run sample statistics. The two builds produced the same aggregate checksum in all 12 runs. The checksum catches changes to the observed values. Protocol tests check packet bytes separately.

| Universal executable | Original | Proposed | Reduction |
| --- | ---: | ---: | ---: |
| App | 7,848,720 B | 2,900,048 B | 63.1% |
| Widget | 1,985,520 B | 379,584 B | 80.9% |

These are signed executable sizes on disk. The proposed packaging strips symbols and keeps debug symbols separately. Neither the timings nor file sizes measure RAM use, radio latency or battery life.

## What changed below the interface

| Area | Original | Proposed |
| --- | --- | --- |
| Inbound packets | Buffer and extract owned packets | Parse contiguous frames directly and buffer fragments |
| Device state | Array and dictionary storage | Inline common EQ channels and button state. Keep the public flags dictionary |
| Reconnection | Discover the control channel | Try a known channel, validate the first state, then rediscover once on failure |
| Command replies | UUID and continuation per request | Complete a single acknowledgement directly. Collect pages only for multi-page requests |
| Multipoint | Query the device list on connection | Fetch when the Multipoint pane opens |
| Overview | Repeating rings | Static illustration with feedback on mode changes |
| Widget | Links the full protocol library | Shares only branding and snapshot types |
| Packaging | SwiftPM release binaries | Per-architecture link-time optimization, symbol stripping and separate debug symbols |

## Screenshot gallery

Both builds use the repository's debug renderer, the same sanitized fixtures and the same window sizes. Solid panels replace glass in offscreen captures. The rendered device readings are examples. The renders cover the app windows and popover, not the OS-hosted desktop widget.

<!-- gallery -->
### R60i NC

<details>
<summary>Main window</summary>

The overview fits battery levels, listening modes, EQ and quick controls in the default window.

| Original | Proposed |
| --- | --- |
| ![Original Main window in light mode](before/r60i-main-light.png) | ![Proposed Main window in light mode](after/r60i-main-light.png) |
| ![Original Main window in dark mode](before/r60i-main-dark.png) | ![Proposed Main window in dark mode](after/r60i-main-dark.png) |

</details>

<details>
<summary>Overview</summary>

The device illustration replaces continuous ring animations. Device identifiers are under a disclosure control.

| Original | Proposed |
| --- | --- |
| ![Original Overview in light mode](before/r60i-overview-light.png) | ![Proposed Overview in light mode](after/r60i-overview-light.png) |
| ![Original Overview in dark mode](before/r60i-overview-dark.png) | ![Proposed Overview in dark mode](after/r60i-overview-dark.png) |

</details>

<details>
<summary>Equalizer</summary>

A labeled gain scale and preset checkmarks accompany GraphicEQ import, preview and export.

| Original | Proposed |
| --- | --- |
| ![Original Equalizer in light mode](before/r60i-equalizer-light.png) | ![Proposed Equalizer in light mode](after/r60i-equalizer-light.png) |
| ![Original Equalizer in dark mode](before/r60i-equalizer-dark.png) | ![Proposed Equalizer in dark mode](after/r60i-equalizer-dark.png) |

</details>

<details>
<summary>Sound modes</summary>

The mode picker sits above model-specific controls. Copy Mode Link provides URLs for Shortcuts.

| Original | Proposed |
| --- | --- |
| ![Original Sound modes in light mode](before/r60i-soundmodes-light.png) | ![Proposed Sound modes in light mode](after/r60i-soundmodes-light.png) |
| ![Original Sound modes in dark mode](before/r60i-soundmodes-dark.png) | ![Proposed Sound modes in dark mode](after/r60i-soundmodes-dark.png) |

</details>

<details>
<summary>Controls</summary>

Compare left and right actions by gesture. Restoring defaults requires confirmation.

| Original | Proposed |
| --- | --- |
| ![Original Controls in light mode](before/r60i-controls-light.png) | ![Proposed Controls in light mode](after/r60i-controls-light.png) |
| ![Original Controls in dark mode](before/r60i-controls-dark.png) | ![Proposed Controls in dark mode](after/r60i-controls-dark.png) |

</details>

<details>
<summary>Spatial audio</summary>

The settings explain the interaction between spatial audio and EQ.

| Original | Proposed |
| --- | --- |
| ![Original Spatial audio in light mode](before/r60i-spatial-light.png) | ![Proposed Spatial audio in light mode](after/r60i-spatial-light.png) |
| ![Original Spatial audio in dark mode](before/r60i-spatial-dark.png) | ![Proposed Spatial audio in dark mode](after/r60i-spatial-dark.png) |

</details>

<details>
<summary>Multipoint</summary>

Opening this pane loads the device list on demand. The fixture has no live Bluetooth connection.

| Original | Proposed |
| --- | --- |
| ![Original Multipoint in light mode](before/r60i-multipoint-light.png) | ![Proposed Multipoint in light mode](after/r60i-multipoint-light.png) |
| ![Original Multipoint in dark mode](before/r60i-multipoint-dark.png) | ![Proposed Multipoint in dark mode](after/r60i-multipoint-dark.png) |

</details>

<details>
<summary>Device settings</summary>

Supported options are grouped by purpose, with model information below them.

| Original | Proposed |
| --- | --- |
| ![Original Device settings in light mode](before/r60i-device-light.png) | ![Proposed Device settings in light mode](after/r60i-device-light.png) |
| ![Original Device settings in dark mode](before/r60i-device-dark.png) | ![Proposed Device settings in dark mode](after/r60i-device-dark.png) |

</details>

<details>
<summary>Menu bar</summary>

The popover includes a device switcher, battery readout and quick audio controls.

| Original | Proposed |
| --- | --- |
| ![Original Menu bar in light mode](before/r60i-menubar-light.png) | ![Proposed Menu bar in light mode](after/r60i-menubar-light.png) |
| ![Original Menu bar in dark mode](before/r60i-menubar-dark.png) | ![Proposed Menu bar in dark mode](after/r60i-menubar-dark.png) |

</details>

<details>
<summary>Mac settings</summary>

The scrollable settings form adds battery alert levels from 10% to 50%.

| Original | Proposed |
| --- | --- |
| ![Original Mac settings in light mode](before/r60i-settings-light.png) | ![Proposed Mac settings in light mode](after/r60i-settings-light.png) |
| ![Original Mac settings in dark mode](before/r60i-settings-dark.png) | ![Proposed Mac settings in dark mode](after/r60i-settings-dark.png) |

</details>

### Liberty 4 NC

<details>
<summary>Main window</summary>

The overview fits battery levels, listening modes, EQ and quick controls in the default window.

| Original | Proposed |
| --- | --- |
| ![Original Main window in dark mode](before/liberty4nc-main-dark.png) | ![Proposed Main window in dark mode](after/liberty4nc-main-dark.png) |

</details>

<details>
<summary>Overview</summary>

The device illustration replaces continuous ring animations. Device identifiers are under a disclosure control.

| Original | Proposed |
| --- | --- |
| ![Original Overview in light mode](before/liberty4nc-overview-light.png) | ![Proposed Overview in light mode](after/liberty4nc-overview-light.png) |
| ![Original Overview in dark mode](before/liberty4nc-overview-dark.png) | ![Proposed Overview in dark mode](after/liberty4nc-overview-dark.png) |

</details>

<details>
<summary>Equalizer</summary>

A labeled gain scale and preset checkmarks accompany GraphicEQ import, preview and export.

| Original | Proposed |
| --- | --- |
| ![Original Equalizer in dark mode](before/liberty4nc-equalizer-dark.png) | ![Proposed Equalizer in dark mode](after/liberty4nc-equalizer-dark.png) |

</details>

<details>
<summary>Sound modes</summary>

The mode picker sits above model-specific controls. Copy Mode Link provides URLs for Shortcuts.

| Original | Proposed |
| --- | --- |
| ![Original Sound modes in dark mode](before/liberty4nc-soundmodes-dark.png) | ![Proposed Sound modes in dark mode](after/liberty4nc-soundmodes-dark.png) |

</details>

<details>
<summary>Controls</summary>

Compare left and right actions by gesture. Restoring defaults requires confirmation.

| Original | Proposed |
| --- | --- |
| ![Original Controls in dark mode](before/liberty4nc-controls-dark.png) | ![Proposed Controls in dark mode](after/liberty4nc-controls-dark.png) |

</details>

<details>
<summary>Device settings</summary>

Supported options are grouped by purpose, with model information below them.

| Original | Proposed |
| --- | --- |
| ![Original Device settings in dark mode](before/liberty4nc-device-dark.png) | ![Proposed Device settings in dark mode](after/liberty4nc-device-dark.png) |

</details>

<details>
<summary>Menu bar</summary>

The popover includes a device switcher, battery readout and quick audio controls.

| Original | Proposed |
| --- | --- |
| ![Original Menu bar in dark mode](before/liberty4nc-menubar-dark.png) | ![Proposed Menu bar in dark mode](after/liberty4nc-menubar-dark.png) |

</details>

### Space Q45

<details>
<summary>Main window</summary>

The overview fits battery levels, listening modes, EQ and quick controls in the default window.

| Original | Proposed |
| --- | --- |
| ![Original Main window in dark mode](before/q45-main-dark.png) | ![Proposed Main window in dark mode](after/q45-main-dark.png) |

</details>

<details>
<summary>Overview</summary>

The device illustration replaces continuous ring animations. Device identifiers are under a disclosure control.

| Original | Proposed |
| --- | --- |
| ![Original Overview in light mode](before/q45-overview-light.png) | ![Proposed Overview in light mode](after/q45-overview-light.png) |
| ![Original Overview in dark mode](before/q45-overview-dark.png) | ![Proposed Overview in dark mode](after/q45-overview-dark.png) |

</details>

<details>
<summary>Equalizer</summary>

A labeled gain scale and preset checkmarks accompany GraphicEQ import, preview and export.

| Original | Proposed |
| --- | --- |
| ![Original Equalizer in dark mode](before/q45-equalizer-dark.png) | ![Proposed Equalizer in dark mode](after/q45-equalizer-dark.png) |

</details>

<details>
<summary>Sound modes</summary>

The mode picker sits above model-specific controls. Copy Mode Link provides URLs for Shortcuts.

| Original | Proposed |
| --- | --- |
| ![Original Sound modes in dark mode](before/q45-soundmodes-dark.png) | ![Proposed Sound modes in dark mode](after/q45-soundmodes-dark.png) |

</details>

<details>
<summary>Controls</summary>

Compare left and right actions by gesture. Restoring defaults requires confirmation.

| Original | Proposed |
| --- | --- |
| ![Original Controls in dark mode](before/q45-controls-dark.png) | ![Proposed Controls in dark mode](after/q45-controls-dark.png) |

</details>

<details>
<summary>Device settings</summary>

Supported options are grouped by purpose, with model information below them.

| Original | Proposed |
| --- | --- |
| ![Original Device settings in dark mode](before/q45-device-dark.png) | ![Proposed Device settings in dark mode](after/q45-device-dark.png) |

</details>

<details>
<summary>Menu bar</summary>

The popover includes a device switcher, battery readout and quick audio controls.

| Original | Proposed |
| --- | --- |
| ![Original Menu bar in dark mode](before/q45-menubar-dark.png) | ![Proposed Menu bar in dark mode](after/q45-menubar-dark.png) |

</details>

### Additional proposed views

[Minimum size in light mode](after/r60i-minimum-light.png) · [Minimum size in dark mode](after/r60i-minimum-dark.png) · [Disconnected](after/disconnected-light.png)

## Reproduce the measurements

Tests ran on an Apple M1 with macOS 27.2.1 and Apple Swift 6.4.2. The microbenchmarks used the same release flags, inputs and benchmark source for both revisions. The proposed benchmark target was added to a temporary copy of the original manifest. Only workloads supported by both revisions were included. The benchmarked source was f323733. The final commit changes only the Mac connection controller, outside the benchmark target.

Download [compare.sh](compare.sh) and run it inside a clone of the fork with both revisions available.

```sh
bash compare.sh 53a0984a0eb1d920ebc97f5b4c9a73eebf393f7c c4f9ec421dd9d69c1b7c1fc7ba37b305254766c2 results
```

Each workload warms up for 20% of its iteration count, then records seven samples. The comparison takes the median of six run medians per version, alternating which version runs first. Ratios divide original time by proposed time. Both did real work on the same Mac. Other builds and screenshot rendering overlapped some runs, so use the ranges in the CSV when assessing small differences.

In each checkout, run these commands to generate the images and measure the universal executable sizes.

```sh
swift build --product SoundcoreMac
mkdir -p screenshots
SOUNDCORE_SNAPSHOT_SOLID=1 SOUNDCORE_SNAPSHOT="$PWD/screenshots" .build/debug/SoundcoreMac
./scripts/build-app.sh
./scripts/verify-app.sh build/Kyomei.app
stat -f '%z %N' build/Kyomei.app/Contents/MacOS/Kyomei build/Kyomei.app/Contents/PlugIns/KyomeiWidget.appex/Contents/MacOS/KyomeiWidget
```

The proposed revision passed 50 debug and 50 release tests. The arm64 and x86_64 app and widget passed bundle verification. The disk image passed checksum verification. Earlier development builds connected to a physical R60i NC. The final cache fallback still needs a stale-channel hardware test. The Liberty 4 NC and Q45 screenshots use recorded data.
