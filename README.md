<div align="center">

# Caliente

<img src="resources/drawables/cover-photo.png" alt="Caliente — Garmin data field" width="250" />

**Turn burned calories into a well-earned drink.** 🍹

A [Connect IQ](https://developer.garmin.com/connect-iq/overview/) data field for Garmin devices that converts the calories you burn during a workout into the number of pints or margaritas you've "earned."

</div>

---

## What it does

Caliente is a lightweight Garmin data field that takes your live calorie burn and converts it into something a bit more fun and relatable — how many drinks you've worked off. Instead of staring at a raw calorie number, glance down and see your burn expressed in pints or margaritas.

## Features

- Real-time conversion of calories burned into drink units
- Choice of drink type: **pint** or **margarita**
- Configurable calories-per-drink value, so you can tune it to your favorite pour
- Simple, glanceable display designed for use mid-activity

## Supported devices

Caliente targets a wide range of Garmin Connect IQ devices, including the Fenix, Epix, Forerunner, Venu, vívoactive, and MARQ families (minimum Connect IQ API level 5.2.0). Check `manifest.xml` for the full, up-to-date device list.

## Installation

1. Install [Garmin Connect](https://www.garmin.com/en-US/apps/) on your phone and pair your device.
2. Search for **Caliente** in the [Connect IQ Store](https://apps.garmin.com/) and install it to your device.
3. On your watch, add Caliente as a data field on any activity screen (Settings → Activities & Apps → *your activity* → Data Screens).

### Building from source

```bash
git clone https://github.com/benhmill/caliente.git
cd caliente
```

Open the project in [Visual Studio Code](https://code.visualstudio.com/) with the [Monkey C extension](https://developer.garmin.com/connect-iq/monkey-c/), and build/run using the Connect IQ SDK simulator or a connected device.

## Configuration

Caliente's settings (see `caliente-settings.json`) let you customize:

| Setting | Description |
|---|---|
| Drink type | Choose between pint or margarita |
| Calories per drink | Set the calorie value that equals one drink |

Adjust these from the Connect IQ app's device settings on your phone.

## How it works

While an activity is running, Caliente reads the current calorie burn from the device and divides it by your configured calories-per-drink value, displaying the running total as a whole or fractional number of drinks.

## Contributing

Issues and pull requests are welcome. If you'd like to add a new drink type or tweak the display, feel free to open a PR.

## License

See the repository for license details.