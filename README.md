# Deli Printer CUPS Driver (Legacy)

Unofficial Debian packaging of the official Deli printer driver originally developed for 
China Galaxy Kylin Desktop Operating System ([银河麒麟](https://netdisk.nbdeli.com:4436/v/link/view/97eacaa6a9da404d92ab69443ad8f5b4)).
This project aims to bring support for Deli printers to Debian and other compatible Debian-based Linux distributions by 
extracting and packaging only the components required for CUPS printing.

The package includes:
* CUPS printer filters.
* PPD (PostScript Printer Description) files.
* Printer configuration files required for CUPS integration.

Unnecessary components, such as scanner binaries and proprietary printer configuration 
utilities, are intentionally excluded.

## Why this package?

Some Deli printer models work perfectly with modern driverless printing technologies such as
*IPP Everywhere*. However, driverless printing support may vary between models and
configurations.

This package provides an alternative for users who need to install and configure their 
Deli printers manually using a traditional PPD-based CUPS driver.

It may be particularly useful for older printer models or environments where driverless
printing is unavailable or does not provide the expected functionality.

## Package information
* **Target platform:** Debian and compatible distributions
* **Package format:** Debian (.deb)
* **Printing system:** CUPS
* **Driver architecture:** Legacy PPD-based
* **Scope:** Printing only (no scanning or proprietary configuration utilities)

## Tested printers

This package has been tested on Debian 13 with a **Deli M2000DNWs** printer using both *IPP* and *AppSocket*.
It is expected to work with other Deli models as well, though compatibility may vary. The full list of
available PPD files is in [`src/usr/share/cups/model/Deli`](src/usr/share/cups/model/Deli).

## Build

The package contains prebuilt printer filters; building the Debian package does not compile the driver binaries. 
On a Debian-based system, install the packaging tools and dependencies:

```sh
sudo apt update
sudo apt install build-essential debhelper devscripts dpkg-dev fakeroot libcups2t64 \
  libcupsimage2t64 libcupsfilters1t64 libfontconfig1 liblcms2-2 libjxl0.11 libpng16-16 \
  libdbus-1-3 libtiff6 libxt6 libexif12 libjpeg62-turbo
```

From the repository root, build the package with:

```sh
cd src
dpkg-buildpackage -us -uc -b
```

The resulting `.deb` package is written to the repository root. The current package metadata targets `amd64`.

## Install

### Install from a release

Download the latest `.deb` package for `amd64` from the project's
[GitHub Releases](https://github.com/streamdp/deli-cups-driver/releases/latest) page. In the directory containing
the downloaded package, install it with:

```sh
sudo apt install ./deli-printer-driver_*_amd64.deb
```

### Install a locally built package

From the repository root, install the built package with:

```sh
sudo apt install ./deli-printer-driver_*_amd64.deb
```

In both cases, `apt` installs the package's declared runtime dependencies, including CUPS and Ghostscript. 
After installation, add the printer through your system's printer settings or the CUPS web interface 
at `http://localhost:631`, and select the matching Deli model/PPD.

## License
This project is licensed under the [MIT License](LICENSE).

## Disclaimer
This project and its software are provided "as is", without warranty of any kind, express or implied, including
but not limited to the warranties of merchantability, fitness for a particular purpose, and noninfringement. Use
them at your own risk. This project is not affiliated with, endorsed by, or sponsored by Deli Group Co., Ltd. All
product and company names are trademarks of their respective holders and are used solely for identification purposes.
