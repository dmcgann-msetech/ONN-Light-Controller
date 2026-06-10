ONN_Light – Indicator Control Utility
Version 4.0.0
Developed by Darren McGann – McGann Systems Engineering

This is the fourth major revision of the ONN_Light utility. Previous internal
versions introduced foundational functionality, but Version 4.0.0 represents
a complete overhaul including:
- A rebuilt and hardened command engine
- Automatic COM broadcast logic
- Corruption-safe scripts
- A formal installer with EULA gating
- Desktop shortcut deployment
- Updated documentation and licensing


Overview

ONN_Light is a lightweight utility designed to control an ONN USB indicator light using PowerShell commands.
The software automatically detects available COM ports and sends the appropriate control frame to the device with no user configuration required.

This utility is intended for internal use only and is distributed under the ONN_Light End User License Agreement (EULA).

Included Files

Flash-Red.ps1 – Activates flashing red mode

Solid-Red.ps1 – Activates solid red mode

Light-Off.ps1 – Turns the indicator light off

Setup-ONN-Light.ps1 – Installer script with EULA acceptance window

README.txt – Operational and installation instructions

USERAGREEMENT.txt – Full software license and usage restrictions

System Requirements

Windows 10 or Windows 11

PowerShell 5.1 or later

USB-connected ONN indicator light

Installation Instructions

Extract all files from the downloaded ZIP into a folder of your choice.

Right-click Setup-ONN-Light.ps1 and choose Run with PowerShell.

The installer will display the ONN_Light User Agreement.

If you click I Agree, the installer will:

Copy all required files to C:\ONN-Light

Create three desktop shortcuts:

ONN – Solid Red

ONN – Flash Red

ONN – Light Off

Confirm installation success

If you click I Do Not Agree, installation will exit immediately and make no changes.

Using ONN_Light

Once installed:

Use the desktop shortcuts to change the indicator state

Or run the scripts directly from C:\ONN-Light

If the indicator is not plugged in, the scripts will safely display:
"No COM ports detected. Skipping (no ONN light connected)."

Uninstallation

To remove ONN_Light:

Delete C:\ONN-Light

Delete the three desktop shortcuts
No registry modifications or background services are installed.

Troubleshooting

No COM ports detected: The device may not be fully seated in the USB port. Reconnect it.

Light doesn’t respond: Try a different USB port; Windows may not have enumerated it properly.

Script window flashes and closes: Right-click → Run with PowerShell to view the output.

Support

For modifications, redistribution authorization, or technical support, contact:
McGann Systems Engineering