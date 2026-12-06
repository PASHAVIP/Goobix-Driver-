# Goobix Driver v0.1.0-alpha — release candidate

Goobix Driver is developed collaboratively by **PS Tehnik** and **ChatGPT**.

AI assistance does not replace human review or an independent security audit. Original authorship and licenses are retained.

**Research source preview. Not a stable or security-audited authentication product.**
Experimental support for the Goodix GF511 USB fingerprint sensor (27c6:5110) through libfprint/fprintd.
Tested hardware baseline: x86_64, Zorin OS 18 (Ubuntu 24.04 noble).
Derived from [buxel/libfprint](https://github.com/buxel/libfprint), pinned revision
8c3674092ed29bfc6bf0fcf73b24fd821393508c; upstream libfprint and Goodix/SIGFM contributors retain their attribution.
This local candidate contains the upstream reference, local source patch and build instructions. The tested installed binary is intentionally not included: the new source build has a different hash and has not been hardware-qualified.
Existing baseline results: 50/60 genuine attempts (83.3%), including 32/40 (80%) in natural-use sessions; no technical errors in those sessions. One participant, one finger, one device. These are not measurements of false acceptance or proof of security.
See [BUILD.md](BUILD.md), [SECURITY.md](SECURITY.md), [release gates](docs/RELEASE-GATES.md) and [Russian documentation](README.ru.md).
No raw fingerprint images, templates, personal logs, individual attempt records or capture files are part of this candidate. The existing local installation kit remains separate.
Public publication requires owner approval and completion of the applicable release gates.

## Attribution

Upstream libfprint authors: see AUTHORS.upstream and original source headers. Goodix GF511 support derives from buxel/libfprint at the pinned revision and its upstream contributors. Local modification notices are included in the release patch. Historical dates and rights still require confirmation.

## Automated checks

See [CI build checks](ci/README.md). Local offline build and unit tests passed; the hosted workflow has not yet run.
