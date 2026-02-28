# Sex Toy Hackathon — Workshop Examples

Simple example code for getting started with sex toy hacking. Four progressively more advanced examples across Arduino, Processing, HTML, and Python.

These examples were created for the **Hacking Vibrators** workshop by [Sabrina Verhage](https://github.com/sabrinaverhage).

---

## What's in this repo

### Arduino — Direct Motor Control

Basic PWM motor control using a transistor. No software needed beyond the Arduino IDE.

| File | Description |
|---|---|
| `SexToyHackathon01.ino` | Motor on/off (1 second on, 1 second off) |
| `SexToyHackathon02.ino` | Motor ramp up and ramp down |

**Circuit:** BC547 NPN transistor with Base → pin 11, Emitter → GND, Collector → motor (other motor lead to 5V). Flyback diode across the motor leads with the striped side to 5V.

### Processing — Intiface Control via Websockets

Control a connected device through [Intiface Central](https://intiface.com/central/) using Processing's websocket library.

| File | Description |
|---|---|
| `SexToyHackathon01.pde` | Keyboard control: `l` = list devices, `v` = random vibrate, `b` = stop |
| `SexToyHackathon02.pde` | Mouse GUI: click to toggle on/off, move mouse to control intensity |
| `WSFunctions.pde` | Shared websocket helper functions (goes in the same sketch folder) |

**Requires:** [Processing](https://processing.org/) + the Websockets library (install via Sketch → Import Library → Manage Libraries)

### HTML — Browser Control (Zero Dependencies)

A single HTML file that connects to Intiface Central via raw websockets. No libraries, no build tools, no server needed — just open the file in a browser.

| File | Description |
|---|---|
| `SexToyHackathon01.html` | Click to toggle, mouse/touch to control intensity. Works on desktop and mobile. |

### Python — Using the Buttplug Library

The cleanest starting point for building more complex applications (API integrations, sensor input, generative systems, etc).

| File | Description |
|---|---|
| `SexToyHackathon01.py` | Terminal-based controller: type commands to vibrate, stop, list devices |

**Install:** `pip install buttplug`

---

## Getting Started

All examples that use Intiface (Processing, HTML, Python) follow the same setup:

1. Download and install [Intiface Central](https://intiface.com/central/) (available for Windows, macOS, Linux, Android, and iOS)
2. Open Intiface Central and **start the server**
3. Make sure your device is connected (it should show up in Intiface's device list)
4. Run one of the examples

The examples connect to `ws://localhost:12345` which is the default Intiface Central address.

---

## Acknowledgements

These examples are built on top of the [Buttplug](https://buttplug.io) intimate hardware control library and [Intiface Central](https://intiface.com/central/), created by [Kyle Machulis (qDot)](https://github.com/qdot). Buttplug is open-source (BSD 3-Clause) and supports 750+ devices across all major platforms.

The Python example uses the official [`buttplug`](https://pypi.org/project/buttplug/) Python package. The Arduino examples are based on *Motor Control with a Transistor* by Scott Fitzgerald.

**Support the Buttplug project:** [GitHub Sponsors](https://github.com/sponsors/qdot) · [Patreon](https://patreon.com/qdot) · [Ko-Fi](https://ko-fi.com/qdot76367)

**Resources:** [Developer Guide](https://buttplug.io/docs/dev-guide/) · [Protocol Spec](https://buttplug.io/docs/spec/) · [IoST Index](https://iostindex.com) · [Awesome Buttplug](https://github.com/buttplugio/awesome-buttplug) · [Discord](https://discord.buttplug.io)

---

## License

The workshop example code in this repository is available under the [MIT License](LICENSE).

Buttplug and Intiface Central are separate projects with their own licenses (see credits above). 
