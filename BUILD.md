# Build (non-installing)

Goobix Driver is developed collaboratively by **PS Tehnik** and **ChatGPT**.

AI assistance does not replace human review or an independent security audit. Original authorship and licenses are retained.

Reference environment: Zorin OS 18 / Ubuntu 24.04 noble, x86_64.
Required build tools: GCC, Meson, Ninja, pkg-config, GLib, GUsb, GnuTLS development packages. Other optional dependencies may be detected by Meson.
Verified tools: GCC 13.3.0, Meson 1.3.2, Ninja 1.11.1.
Obtain the upstream source at the exact revision in a separate directory. Do not execute builds as root on a production authentication host.
```sh
git clone https://github.com/buxel/libfprint.git upstream
git -C upstream checkout --detach 8c3674092ed29bfc6bf0fcf73b24fd821393508c
git -C upstream apply --check "$PWD/patches/goobix-local.patch"
git -C upstream apply "$PWD/patches/goobix-local.patch"
git -C upstream apply --check "$PWD/patches/release-notices.patch"
git -C upstream apply "$PWD/patches/release-notices.patch"
meson setup build upstream --wrap-mode=nodownload -Ddrivers=goodixtls511 -Dgoodixtls=enabled -Ddoc=false -Dgtk-examples=false -Dinstalled-tests=false -Dintrospection=false -Dudev_hwdb=disabled -Dudev_rules=disabled
ninja -C build
sha256sum build/libfprint/libfprint-2.so.2.0.0
```
Do not run ninja install or modify system authentication. These commands produce a research build, not the previously installed binary. The local verification used an archived copy of the exact upstream revision, not a fresh network clone. Driver replay tests were not run; introspection is disabled. See docs/BUILD-RESULT.md.

The notice-only patch is added during release preparation, after the previously verified build. Historical modification dates remain to be confirmed.
