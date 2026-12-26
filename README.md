![VehicleTax — Daily Vehicle Tax & Native 3D Phone App for GTA VI](thumbnail.jpg)

# VehicleTax (GTA VI / VODKA)

A standalone **C++ ASI mod** for **GTA VI (VODKA + ViceHook)** that adds a realistic **daily vehicle tax system** billed automatically from your **BuckMe checking account** at **08:00 AM** in-game time — complete with a **native 3D in-phone app**, a **custom smartphone home-screen icon**, **built-in multi-app Phone Hub support**, **Scooter Bros delivery blocking** for unpaid vehicles, and automatic **8-language localization**.

---

## In-Game Preview

<p align="center">
  <img src="HANDY.png" alt="VehicleTax Native 3D In-Phone App" width="420" />
</p>

---

## Features

- **100% Standalone ASI + Built-in Multi-App Phone Hub:**
  - Only depends on `ViceHook.dll` and built-in Windows libraries (`KERNEL32.dll`, `USER32.dll`, `gdiplus.dll`) — zero dependency on Kerosene or any external helper DLL.
  - **Built-in VicePhoneHub:** Compiled directly into `VehicleTax.asi` (and `CryptoTrade.asi`). Works standalone on its own icon, and when installed together with other compatible phone mods (such as **ViceCrypt / CryptoTrade** alongside **Homestead**), automatically groups them into a clean **Apps Hub** tile on slot 16 with zero hook conflicts.
- **Native 3D Smartphone Integration:**
  - Adds a dedicated **custom circular app icon** right onto GTA VI's 3D phone home screen grid (coexists cleanly alongside mods like **Homestead** and **ViceCrypt**).
  - Renders the entire tax dashboard directly **inside the 3D smartphone display** via D3D12 — no external 2D overlay window when opened from the phone.
- **Automatic Daily Tax Billing (08:00 AM In-Game):**
  - Reads your full owned vehicle fleet directly from GTA VI's inventory in **< 0.3 ms** (zero stutter).
  - Scales daily tax rates by vehicle class — Supercars & Sports cars cost the most, scaling down through Muscle, SUVs, Sedans, Vans, and Motorcycles (all rates fully customizable in `VehicleTax.ini`).
  - Charges all payable vehicles in **one single clean BuckMe checking account transaction** (no cash fallback, no transaction spam).
- **Scooter Bros Delivery Lock:**
  - If your BuckMe account cannot cover a vehicle's daily tax, that vehicle becomes **overdue** and its delivery in the **Scooter Bros** phone app is blocked until you pay the overdue balance.
- **Pay Back Overdue Taxes In-Phone:**
  - View every owned vehicle, its class badge, daily rate, delivery status, and overdue amount directly on your smartphone.
  - Pay an individual vehicle or settle **all overdue taxes** with a single keypress to immediately unlock Scooter Bros delivery.
- **Automatic 8-Language Localization:**
  - Automatically matches your active GTA VI language: **English, German, French, Italian, Spanish, Portuguese, Polish, and Russian** (can also be overridden in `VehicleTax.ini`).
- **Persistent State & Clean Hot-Reload (`Insert`):**
  - Overdue balances persist across game sessions in `VehicleTax_state.ini`.

---

## Requirements

- **GTA VI** running via **VODKA**
- **ViceHook** (`ViceHook.dll` installed in VODKA's `mods` folder)

---

## Installation

### Automatic (Recommended)

1. Extract this package.
2. Double-click **`Install.bat`**.
3. Enter your VODKA folder path (e.g., `C:\Users\YourName\AppData\Local\VODKA`) — or press **`Enter`** to accept the auto-detected default path.
4. `VehicleTax.asi`, `VehicleTax.ini`, and `VehicleTax\assets\` will be installed into `<VODKA>\mods\`.

> **Note on Multi-App Compatibility (Phone Hub):** No separate PhoneHub file is required — the shared `VicePhoneHub` is built directly into both `VehicleTax.asi` and `CryptoTrade.asi`.

### Manual

Copy the contents of the `files\` folder into your VODKA `mods` folder (default: `%LOCALAPPDATA%\VODKA\mods\`):

- `files\VehicleTax.asi` → `<VODKA>\mods\VehicleTax.asi`
- `files\VehicleTax.ini` → `<VODKA>\mods\VehicleTax.ini`
- `files\VehicleTax\assets\app_icon.png` → `<VODKA>\mods\VehicleTax\assets\app_icon.png`
- `files\VehicleTax\assets\app_banner.png` → `<VODKA>\mods\VehicleTax\assets\app_banner.png`

### Uninstall

Run **`Uninstall.bat`** and enter your VODKA folder path, or manually remove `VehicleTax.asi`, `VehicleTax.ini`, `VehicleTax_state.ini`, and the `VehicleTax\` folder from `<VODKA>\mods\`.

---

## Controls

### Inside the 3D Phone App

| Input (Keyboard / Controller) | Action |
|---|---|
| **`↑` / `↓`** or **D-Pad Up / Down** | Scroll owned vehicle list |
| **`←` / `→`** or **D-Pad Left / Right** | Switch between single-vehicle and pay-all button |
| **`Enter`** or **`A`** | Pay selected vehicle's overdue tax (or pay all if right button is focused) |
| **`Space`** or **`X`** | Pay all overdue vehicle taxes in one BuckMe transaction |
| **`Esc` / `Backspace`** or **`B`** | Return to the 3D phone home screen |

### Optional Hotkeys

| Key | Default | Action |
|---|---|---|
| **`F8`** | `0x77` | Toggle the VehicleTax app directly |
| **`F9`** | `0x78` | Manually trigger a tax billing cycle (testing) |
| **`Shift + F9`** | — | Simulate an unpaid billing cycle to test overdue & Scooter Bros lock |
| **`Insert`** | — | Hot-reload plugins & `VehicleTax.ini` changes in-game |

---

## Configuration (`VehicleTax.ini`)

### `[General]`

| Option | Default | Description |
|---|---|---|
| `BillingHour` | `8` | In-game hour for daily automatic tax billing (`0`–`23`) |
| `BillingMinute` | `0` | In-game minute for daily automatic tax billing (`0`–`59`) |
| `BlockScooterBros` | `1` | `1` = block Scooter Bros delivery for overdue vehicles, `0` = off |
| `RegisterPhoneTile` | `1` | `1` = add VehicleTax tile & custom icon to the 3D phone home screen |
| `PhoneTileIconHash` | `0x0` | Leave `0x0` to use the custom `app_icon.png` without stock icon flicker |
| `Language` | `auto` | `auto` (matches game language) or `en`, `de`, `fr`, `it`, `es`, `pt`, `pl`, `ru` |
| `ShowNotification` | `1` | `1` = show concise in-game billing / payment notifications |
| `DebugLog` | `0` | `0` = quiet (default), `1` = verbose diagnostics in `ViceHook.log` |
| `OpenAppKey` | `0x77` | Virtual-key code for optional hotkey (`0x77` = `F8`, `0` = disabled) |
| `ForceBillKey` | `0x78` | Virtual-key code for manual billing test (`0x78` = `F9`, `0` = disabled) |

### `[TaxRates]` (Daily Tax in `$`)

| Vehicle Class | Default Daily Tax |
|---|---|
| `Super` | `$400` |
| `Sports` | `$300` |
| `Planes` | `$280` |
| `Helicopters` | `$265` |
| `SportsClassics` | `$215` |
| `Boats` | `$165` |
| `Muscle` | `$150` |
| `SUVsAndPickups` | `$115` |
| `OffRoad` | `$100` |
| `CoupesAndSedans` | `$85` |
| `VansAndBuses` | `$65` |
| `IndustrialAndUtility` | `$60` |
| `EmergencyAndMilitary` / `PoliceAndService` / `SpecialVersions` | `$50` |
| `MotorcyclesAndBicycles` | `$35` |
| `TrailersAndTrains` | `$15` |
| `DefaultUnknown` | `$85` |

---

## Notes

- Intended for **offline single-player** only.
- Fully compatible alongside **Homestead** and **ViceCrypt (CryptoTrade)** via the built-in **VicePhoneHub**.

---

## Author & Sharing

- **Author:** **Integer**
- **Redistribution / Sharing:** If you share, showcase, or redistribute this mod anywhere, you **must credit Integer as the author** and **include a link/reference back to the original repository**.
