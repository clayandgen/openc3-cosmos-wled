# OpenC3 COSMOS WLED Plugin

<p align="center">
  <img src="public/store_img.png" alt="WLED plugin" width="400">
</p>

Command and control a [WLED](https://kno.wled.ge/) LED controller from OpenC3
COSMOS over WLED's [JSON HTTP API](https://kno.wled.ge/interfaces/json-api/).

## What it does

- Connects to a WLED device on your network via `http_client_interface.rb`.
- Sends commands: power on/off/toggle, brightness, RGB color, effect (with
  speed/intensity), palette, and preset load.
- Polls the device and provides `STATE` (from `/json/state`) and `INFO`
  (from `/json/info`) telemetry, refreshed automatically every few seconds.
- Ships a `WLED Control` telemetry screen and a demo Script Runner procedure.

## Install parameters

When installing the plugin, set:

| Variable | Default | Description |
| --- | --- | --- |
| `wled_target_name` | `WLED` | COSMOS target name |
| `wled_hostname` | `192.168.1.5` | IP address or hostname of the WLED device |
| `wled_port` | `80` | HTTP port WLED listens on |

> COSMOS runs in Docker — reach WLED by its LAN IP directly (not
> `host.docker.internal`). Make sure the COSMOS host can route to that IP.

## Commands

| Command | Purpose |
| --- | --- |
| `WLED POWER with STATE ON/OFF` | Turn on or off |
| `WLED TOGGLE` | Toggle power |
| `WLED BRIGHTNESS with BRIGHTNESS 0-255` | Master brightness |
| `WLED COLOR with RED r, GREEN g, BLUE b` | Primary color of main segment |
| `WLED EFFECT with FX n, SPEED s, INTENSITY i` | Effect + speed/intensity (FX is a named dropdown) |
| `WLED PALETTE with PALETTE n` | Color palette (named dropdown) |
| `WLED PRESET with PRESET id` | Load a saved preset |
| `WLED GET_STATE` / `WLED GET_INFO` | Force a telemetry refresh |

## Telemetry

- `WLED STATE` — power, brightness, RGB, effect, speed, palette, per-segment state.
- `WLED INFO` — name, firmware version, LED count, FPS, WiFi signal, uptime, etc.

## Scripting

```ruby
load_utility 'WLED/lib/wled.rb'
wled = Wled.new
wled.on
wled.color(0, 128, 255)
wled.effect(9, speed: 200)  # Rainbow
```

### Light show

`targets/WLED/procedures/light_show.rb` is a ready-to-run sequenced show
(color wipes, strobes, moving effects, palette cycling, brightness-pulse
finale). Run it from Script Runner: Target `WLED`, Procedure `light_show.rb`.

## How it works

- Commands POST JSON to `/json/state`; telemetry is fetched with GET requests.
- FX and PALETTE parameters carry the full named list from the device firmware
  as COSMOS states, so Command Sender shows dropdowns instead of raw numbers.
- WLED requires `Content-Type: application/json` (it returns HTTP 400 without
  it). A small custom interface, `wled_http_client_interface.rb`, forces that
  header on every POST — see the comment in that file for the details.

## Building

```
<Path to COSMOS>/openc3.sh cli rake build VERSION=1.0.0
```

Then install the resulting `.gem` from the COSMOS Admin Tool → Plugins tab.

## License

MIT. See [LICENSE.md](LICENSE.md).
