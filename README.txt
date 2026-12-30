# AiPlayerMC build patch

This patch adds a build script and GitHub Actions workflow for the public
AiPlayerMC repository, targeting Minecraft 1.21.1, Fabric Loader 0.16.9,
Fabric API 0.110.0+1.21.1, and Java 21.

## Apply it
Copy `build.gradle`, `build.sh`, and `.github/workflows/build.yml` into the
root of your AiPlayerMC repository, replacing the existing `build.gradle`.

Then open the repository's **Actions** tab, choose
**Build AiPlayerMC Fabric 1.21.1**, and press **Run workflow**.

When the run succeeds, open that run and download the
`AiPlayerMC-Fabric-1.21.1` artifact. The JAR will be inside the downloaded ZIP.

## Important
This patch fixes the source layout and supplies a reproducible build workflow.
It does NOT implement the full requested gameplay feature set or prove that
the existing Java code compiles. The first cloud build may reveal Java/API
errors in the original sources; those must be fixed before a usable JAR exists.
