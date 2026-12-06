# Deli Printer Cups Driver (Legacy)

Unofficial Debian packaging of the official Deli printer driver originally developed for 
China Galaxy Kylin Desktop Operating System (银河麒麟). This project aims to bring support 
for Deli printers to Debian and other compatible Debian-based Linux distributions by 
extracting and packaging only the components required for CUPS printing.

The package includes:
* CUPS printer filters.
* PPD (PostScript Printer Description) files.
* Printer configuration files required for CUPS integration.

Unnecessary components, such as scanner binaries and proprietary printer configuration 
utilities, are intentionally excluded.

## Why this package?

Some Deli printer models work perfectly with modern driverless printing technologies such 
as IPP Everywhere. However, driverless printing support may vary between models and 
configurations.

This package provides an alternative for users who need to install and configure their 
Deli printers manually using a traditional PPD-based CUPS driver.

It may be particularly useful for older printer models or environments where driverless
printing is unavailable or does not provide the expected functionality.

## Package information
* **Original driver:** Official Deli driver for China Galaxy Kylin OS
* **Target platform:** Debian and compatible distributions
* **Package format:** Debian (.deb)
* **Printing system:** CUPS
* **Driver architecture:** Legacy PPD-based
* **Scope:** Printing only (no scanning or proprietary configuration utilities)
