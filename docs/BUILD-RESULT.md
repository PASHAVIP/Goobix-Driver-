# Build verification

Archive of pinned upstream commit + local patch, 5/5 changed files byte-identical to current source. Meson setup and Ninja build completed (106 build steps).

New build SHA-256: `edeeb28682c2f233a9b3e9cfec49d9c1d14f6d02501aa15d30d84e3f892df634`

Installed baseline SHA-256: `61443c76a6017d6a8a5989ff3d47128cec633a65258c23a3d67f0f81b88e6e1d`

Hashes differ; no binary equivalence claim. No new library installed. Driver replay tests skipped by build configuration because introspection is disabled.

Unit suite: 3/3 passed (fpi-device, fpi-ssm, fpi-assembling). Bubblewrap isolated USB, /run and /sys; no hardware validation.

Basic pattern scan of added patch lines: no local-path patterns, private-key delimiters or credential assignment patterns found. Not a complete privacy/security review.

Notice-only patch applied and incremental build completed (11 steps), SHA-256: `13fe74e3fe2f70127dfad1fa29f597e64dd467831a3591c77b2470d0fd01e6db`. Prior unit-test results refer to the pre-notice build. No hardware test or binary equivalence claim.

Final notice-bearing candidate: isolated unit tests 3/3 passed, zero failures, skips or timeouts. No physical scanner access.

The attribution header was revised after the last build: five source files were checked to contain only new comment headers, with all prior bytes unchanged. The earlier compiled candidate has not been rebuilt with the revised headers.

Automated build-check script: fresh offline source archive, both release patches, unprivileged user in Bubblewrap without physical USB or network. 106 build steps; 3/3 unit tests passed, zero failures. Result SHA-256: `81affbbc6feca0d850892a05fe74703ea9afbb4ed2b0c8117dd9d6fdb83c2e6c`. This validates the local archive branch of the script, not GitHub-hosted CI or hardware.
