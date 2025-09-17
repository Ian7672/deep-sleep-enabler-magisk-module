# Deep Sleep Enabler (v1)

**Developer:** Ian7672  
**Version:** 1.0

## Description
This Magisk module forces the CPU into **deep sleep** when the screen is off to save battery.  
It is a **simple version** (v1) using an event-based listener to detect screen on/off states.

## Features
- Detects screen ON/OFF events using kernel logs (`/dev/kmsg`).  
- Forces CPU into deep sleep when the screen is OFF.  
- Lightweight and efficient: no continuous polling loop.  
- Simple fallback for devices with different event strings.

## Notes
- Some apps (e.g., WhatsApp, Telegram) may **receive notifications delayed** while deep sleep is active.  
- Not all devices fully support forced deep sleep due to kernel/vendor limitations.

## Installation
1. Copy the `DeepSleepEnabler` folder to `Magisk Manager > Modules > Add`.  
2. Enable the module and reboot.

## License
Free to use, please keep the developer credit.
