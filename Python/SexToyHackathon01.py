"""
Sex Toy Hackathon - Python Controller

Communicate to Intiface through the buttplug library.
This is a Python example.

Install:
    pip install buttplug

Usage:
    1. Open Intiface Central and start the server
    2. Connect your device in Intiface
    3. Run this script: python SexToyHackathon01.py

Controls:
    l = list devices
    v = vibrate at random intensity
    1-9 = vibrate at that intensity (1=10%, 9=90%)
    0 = full power (100%)
    b = stop device
    q = quit

by Sabrina Verhage and Claude
"""

import asyncio
import random
from buttplug import ButtplugClient, DeviceOutputCommand, OutputType


async def main():
    print("Sex Toy Hackathon 04 - Python Controller")
    print("=========================================\n")

    # ── connect to Intiface Central ──
    client = ButtplugClient("Python Hackathon Client")

    # set up event callbacks
    client.on_device_added = lambda dev: print(f"  >>> device added: {dev.name}")
    client.on_device_removed = lambda dev: print(f"  >>> device removed: {dev.name}")

    connector = "ws://127.0.0.1:12345"

    try:
        await client.connect(connector)
    except Exception as e:
        print(f"connection failed: {e}")
        print("is Intiface Central running?")
        return

    print("connected to Intiface Central\n")

    # ── scan for devices ──
    print("scanning for devices...")
    await client.start_scanning()
    await asyncio.sleep(3)
    await client.stop_scanning()

    if not client.devices:
        print("no devices found - make sure your device is connected in Intiface")
        await client.disconnect()
        return

    # use the first device found
    device = list(client.devices.values())[0]
    print(f"using device: {device.name}\n")
    print("controls: l=list  v=random vibrate  1-9=intensity  0=full  b=stop  q=quit\n")

    # ── input loop ──
    try:
        while True:
            cmd = await asyncio.to_thread(input, "> ")
            cmd = cmd.strip().lower()

            if cmd == "q":
                await device.stop()
                print("bye!")
                break

            elif cmd == "l":
                for dev in client.devices.values():
                    print(f"  {dev.name} (index: {dev.index})")

            elif cmd == "v":
                speed = random.random()
                print(f"  vibrate: {speed:.2f}")
                await device.run_output(DeviceOutputCommand(OutputType.VIBRATE, speed))

            elif cmd == "b":
                await device.stop()
                print("  stopped")

            elif cmd in "0123456789":
                speed = 1.0 if cmd == "0" else int(cmd) / 10.0
                print(f"  vibrate: {speed:.1f}")
                await device.run_output(DeviceOutputCommand(OutputType.VIBRATE, speed))

            else:
                print("  commands: l=list  v=random vibrate  1-9=intensity  0=full  b=stop  q=quit")

    except KeyboardInterrupt:
        await device.stop()
        print("\nbye!")

    await client.disconnect()


if __name__ == "__main__":
    asyncio.run(main())
