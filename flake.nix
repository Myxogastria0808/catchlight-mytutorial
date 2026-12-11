{
  description = "catchlight-mytutorial";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    inputs:
    inputs.flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = inputs.nixpkgs.legacyPackages.${system};
        inherit (pkgs) lib stdenv;

        editorLibs = lib.optionals stdenv.isLinux (
          with pkgs;
          [
            libxkbcommon # NEEDED: libxkbcommon.so.0, libxkbcommon-x11.so.0
            libxcb # NEEDED: libxcb.so.1
            stdenv.cc.cc.lib # NEEDED: libgcc_s.so.1
            vulkan-loader # dlopen: libvulkan.so.1（need if displayed）
            wayland # dlopen: libwayland-client.so.0（only need Wayland session）
          ]
        );
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [ bun ];
          env = lib.optionalAttrs stdenv.isLinux {
            LD_LIBRARY_PATH = lib.makeLibraryPath editorLibs;
          };
        };
      }
    );
}

