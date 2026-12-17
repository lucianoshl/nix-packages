# nix-packages

A flake with Nix packages for software that is not in nixpkgs. The Nix files of this
repository are MIT; every package keeps the license of the software it packages (see
`meta.license` of each one).

## Packages

| package | what it is | how it is built |
| --- | --- | --- |
| `arara-voice` | [Arara](https://github.com/davimatosms/Arara-voice): free, offline voice dictation for Brazilian Portuguese (Whisper), pastes the text at the cursor | wraps the official AppImage (binary) |

## Use

Run one without installing:

```sh
nix run github:lucianoshl/nix-packages#arara-voice
```

In a flake (NixOS or home-manager):

```nix
{
  inputs.nix-packages.url = "github:lucianoshl/nix-packages";
  inputs.nix-packages.inputs.nixpkgs.follows = "nixpkgs";

  # as an overlay, the packages go in `pkgs`
  nixpkgs.overlays = [ inputs.nix-packages.overlays.default ];
  environment.systemPackages = [ pkgs.arara-voice ];

  # or straight from the flake
  environment.systemPackages = [ inputs.nix-packages.packages.${pkgs.system}.arara-voice ];
}
```

## Adding a package

Make `pkgs/<name>/default.nix` (a `callPackage` function). The flake picks up every folder of
`pkgs/` by itself, so nothing else needs to change. Then:

```sh
git add pkgs/<name>
nix build .#<name>
```

Set `meta.license`, `meta.platforms`, `meta.mainProgram` and, when the package is a
pre-compiled binary, `meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]`.

Format with `nix fmt`. Pull requests and issues are welcome.
