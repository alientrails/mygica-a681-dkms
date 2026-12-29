# Progress

![Project progress: 77%](.github/progress.svg)

**Overall: 77%** (10 of 13 milestones) · **Stage:** Maintenance · **Last reviewed:** 2026-12-17

## Summary
A DKMS package that brings the MyGica / Geniatech A681 USB TV tuner (USB ID 1f4d:a681) to current Linux kernels for ATSC 1.0 and clear QAM. It builds, installs and works on the four platforms listed in the README, and a crash on unplug was fixed in September. What is left is upkeep: no recorded clear QAM test, no automated build check against new kernels, and no tagged release.

## Milestones
- [x] Driver ported: USB bridge code cut down to the A681, with the MN88436 demodulator and MxL603 tuner code linked into one module (`cxusb.c`, `mn88436.c`, original kept in `upstream/`)
- [x] DKMS packaging with automatic rebuild on kernel updates (`dkms.conf`, `Makefile`)
- [x] Install and uninstall scripts (`install-dkms.sh`, `uninstall-dkms.sh`)
- [x] Installs as its own module `mygica_a681` and claims only the one USB ID, so the distro `dvb-usb-cxusb` module is left alone (`Makefile`, `cxusb.c` device table)
- [x] Verified on x86_64 Debian 13, kernel 6.12 (README table)
- [x] Verified on Raspberry Pi 3, 4 and 5, kernel 6.18 (README table)
- [x] Over-the-air ATSC scan and live TV working through NextPVR (README, NextPVR section)
- [x] Unplug bug fixed: module reference count no longer underflows (commit 4c933ca)
- [x] GPL-2.0 license file (`LICENSE`, commit d0ce6d4)
- [x] README covers build, install, validation and NextPVR setup (`README.md`)
- [ ] Clear QAM reception tested and recorded (the README claims support but records no test)
- [ ] Automated build check against new kernel headers (no CI workflow in the repo)
- [ ] Tagged release (version is 0.1.0 in `dkms.conf`, the repo has no tags)

## Recent activity
- 2026-12-29: Fixes from a code review: builds on kernels with analog cxusb support enabled (Ubuntu and others), no longer hangs on suspend while in use or crashes when an application closes the tuner after it was unplugged, reports signal strength and SNR in the right units, and the installer copies only the driver files. Checked with an emulated tuner on Ubuntu kernels 6.8 and 7.0, not on a real one.
- 2026-09-30: Take a module reference for the linked-in demodulator on attach, which fixes device nodes failing and a kernel crash after unplugging (4c933ca).
- 2026-09-30: README update (b9f6bfb).
- 2026-08-10: Five README updates, including the tested platforms table.
- 2026-06-25: Initial commit, license added, firmware install script removed (3743b88, d0ce6d4, 2193fdf).

## Next up
- Try suspend, unplugging while watching, and the signal readings on a real tuner.
- Retest the September unplug fix on the Raspberry Pi platforms and note the result in the README.
- Test clear QAM on a cable feed and record it.
- Tag the current state as a release and bump the version past 0.1.0.
- Add a CI job that builds the module against recent kernel headers.
- Remove the device tables and code for other tuners that are still in `cxusb.c` but never used.

## Blockers and open questions
- The unplug fix was seen and tested on x86_64, kernel 6.12.107. The README table still lists 6.12.86 and does not say whether the Raspberry Pi builds were retested after the fix.
- `cxusb.c` still carries properties and firmware code for other devices that the module never registers.
- Secure Boot systems need the DKMS signing key enrolled. The README does not mention this.

## How this is tracked
The percentage is completed milestones divided by total milestones in the list above. To update: tick or add milestones, recompute the percentage, update the "Overall" line, then update `.github/progress.svg` (set the fill bar width to percent x 6 and edit the two text labels). The bar at the top of the README shows that image.
