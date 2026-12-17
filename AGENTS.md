# AGENTS.md

Public flake of Nix packages that are not in nixpkgs. Everything here is public: no
secrets, no private paths, no machine-specific configuration.

- One folder per package: `pkgs/<name>/default.nix`, a `callPackage` function. The flake
  reads `pkgs/` by itself, so `flake.nix` does not change when a package is added.
- Name the folder as the program is known (lowercase, with hyphens), not by its vendor.
- New files must be tracked (`git add`) for Nix to see them.
- Build with `nix build .#<name>`; the package has to build before it is committed.
- Fill `meta`: `description`, `homepage`, `license` (the one of the software, not of this
  repository), `platforms`, `mainProgram`, and `sourceProvenance` for binaries.
- Prefer building from source. A pre-compiled binary (AppImage, .deb, a release tarball)
  is acceptable when the build from source is not practical; say so in the README table.
- Pin versions and hashes. Do not use `fetchurl` of a "latest" URL.
- Write comments and the README in English, because this is for the community.
