# Automated build checks

Goobix Driver is developed collaboratively by **PS Tehnik** and **ChatGPT**.

AI assistance does not replace human review or an independent security audit. Original authorship and licenses are retained.

The workflow uses an Ubuntu 24.04 GitHub-hosted runner, a read-only repository token and a pinned checkout action. It fetches the pinned upstream revision, applies the two release patches, builds and runs the existing unit suite. It never installs the resulting library or publishes it. The optional local archive input is restricted to the verified source archive by SHA-256.

The GitHub workflow has not yet been executed on GitHub. Hosted runner results and hardware performance are separate checks. Review the action pin and build dependencies before enabling the workflow.

Local result: fresh offline build completed, 106/106 steps and 3/3 unit tests. Workflow YAML parsed; read-only permission and checkout pin checked. Hosted-runner execution remains pending.
