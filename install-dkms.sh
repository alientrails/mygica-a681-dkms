#!/bin/sh
set -eu

name=mygica-a681
version=0.1.0
source_dir=/usr/src/$name-$version

test "$(id -u)" -eq 0 || { echo "run as root" >&2; exit 1; }

# Install the files next to this script, wherever it is run from.
here=$(dirname -- "$(readlink -f -- "$0")")
for file in dkms.conf Makefile cxusb.c mn88436.c; do
	test -f "$here/$file" || {
		echo "$here/$file is missing, run this script from the driver source" >&2
		exit 1
	}
done

# Nothing to copy if this is the installed copy of the script.
if test "$here" != "$(readlink -m -- "$source_dir")"; then
	rm -rf "$source_dir"
	install -d -o root -g root -m 0755 "$source_dir"
	install -o root -g root -m 0644 "$here"/*.c "$here"/*.h \
		"$here/Makefile" "$here/dkms.conf" "$here/LICENSE" "$source_dir/"
	install -o root -g root -m 0755 "$here/install-dkms.sh" \
		"$here/uninstall-dkms.sh" "$source_dir/"
fi

dkms remove -m "$name" -v "$version" --all 2>/dev/null || true
dkms add -m "$name" -v "$version"
dkms build -m "$name" -v "$version" -k "$(uname -r)"
dkms install -m "$name" -v "$version" -k "$(uname -r)"
depmod -a "$(uname -r)"
