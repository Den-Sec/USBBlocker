# USBBlocker

Block USB **mass storage** on Windows - USB sticks, external HDD/SSD, and MTP/PTP smartphones - while keeping mouse, keyboard, audio, webcams, printers and other USB peripherals fully working.

A lightweight endpoint-hardening / data-exfiltration control: no agent, no driver to install. It toggles the Windows USB storage class drivers via the registry.

[![License: MIT](https://img.shields.io/badge/License-MIT-c084fc.svg?style=flat-square)](LICENSE)
&nbsp;![Platform](https://img.shields.io/badge/Windows-PowerShell-3776ab?style=flat-square)

> [!WARNING]
> Use only on machines you own or administer. `-Block`/`-Unblock` require local administrator rights. Test before deploying at scale.

## What it does

It sets the `Start` value of three storage-class drivers:

| Driver | Covers |
|--------|--------|
| `USBSTOR` | USB sticks, standard external HDD/SSD |
| `UASPStor` | high-performance USB 3.x drives (USB Attached SCSI) |
| `WpdBusEnum` | Windows Portable Devices (phones in MTP/PTP mode) |

- **Block** &rarr; `Start = 4` (DISABLED): new storage devices are rejected. Drives already mounted stay available until disconnected.
- **Unblock** &rarr; `Start = 3` (DEMAND): storage works normally again.

Everything else on the USB bus (input devices, audio, cameras, dongles) keeps working - those use different drivers.

## Usage

### Interactive (recommended)

Double-click **`USBBlocker.bat`**. It self-elevates (UAC) and shows a menu:

```
[1] Show current status
[2] BLOCK USB storage
[3] UNBLOCK USB storage
[4] Open log
[0] Exit
```

### Command line

Run from an **elevated** PowerShell:

```powershell
.\USBBlocker.ps1 -Status     # show current driver state (no admin needed)
.\USBBlocker.ps1 -Block      # disable USB storage
.\USBBlocker.ps1 -Unblock    # re-enable USB storage
```

## Notes

- Actions are written to `usbblocker.log` next to the script.
- Changes take effect for **newly connected** devices; already-mounted drives remain until unplugged.
- For fleet-wide enforcement prefer Group Policy / Intune - this tool is for quick per-machine control and labs.

## License

[MIT](LICENSE) © Dennis Sepede ([Den-Sec](https://github.com/Den-Sec))
