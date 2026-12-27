# Shelly Outdoor Plug S Gen3 — One-Shot "Auto ON" Timer Script

Script file: [`one_shot_auto_on.js`](./one_shot_auto_on.js)

## Purpose

By default, Shelly's built-in **Auto ON** timer is **persistent**: every time the plug is turned OFF, the countdown starts again and automatically turns the plug back ON.

This script makes **Auto ON** behave as a true **one-shot countdown timer**:
1. Listens for `switch:0` turning **ON** (`toggle` or `timer` event).
2. Reads the current switch configuration (`Switch.GetConfig`).
3. If `auto_on` is enabled (`true`), it immediately disables it (`auto_on: false` via `Switch.SetConfig`) so the timer will not loop the next time you turn the plug OFF.

## Connecting via the Shelly Cloud Web Interface

You can also manage the plug and edit scripts from any desktop browser using Shelly's cloud web interface:

1. Open **[https://control.shelly.cloud/](https://control.shelly.cloud/)**.
2. Sign in with your **Shelly Cloud** account credentials (the same account used in the mobile app).
3. Select your **Shelly Outdoor Plug S Gen3** device to control the switch, configure **Timers**, or manage **Scripts** (`</>`).

## How to Add the Script in the Shelly App

1. Open the **Shelly Smart Control** app and select your **Shelly Outdoor Plug S Gen3** device.
2. Open the **Scripts** section (`</>` icon in the device menu).
3. Tap **Add Script** / **Create Script** and give it a name (e.g., `One-shot Auto ON`).
4. Paste the entire contents of [`one_shot_auto_on.js`](./one_shot_auto_on.js) into the editor and tap **Save**.
5. Toggle **Run on startup** **ON** so the script automatically resumes after power outages or reboots.
6. Tap **Start** (play button) to activate the script.

*(Tip: You can also add the script using the same steps via the plug's local Web UI at `http://<device-ip>` → **Scripts**.)*

## Usage

Whenever you want a one-time delayed start (e.g., turn ON in 2 hours):
1. Turn the plug **OFF**.
2. In the device's **Timers** settings, enable **Auto ON** and set your desired countdown time.
3. Once the countdown finishes and the plug turns **ON**, the script automatically turns **Auto ON** back off so it won't re-trigger later.

> **Tip — Combine with Auto OFF**: Consider also enabling Shelly's built-in **Auto OFF** timer (e.g., turn OFF after 2–3 hours) so you don't have to remember to shut off the power manually. This works cleanly with the script without any changes: `Switch.SetConfig` only sets `auto_on: false` and leaves `auto_off` untouched, so the plug will turn ON after your delay, run for the Auto OFF duration, turn OFF automatically, and stay OFF.
