{
  description = "catchlight-mytutorial";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.bun ];
        env.LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath (
          with pkgs;
          [
            libxkbcommon # NEEDED: libxkbcommon.so.0, libxkbcommon-x11.so.0
            libxcb # NEEDED: libxcb.so.1
            stdenv.cc.cc.lib # NEEDED: libgcc_s.so.1
            vulkan-loader # dlopen: libvulkan.so.1（need if displayed）
            wayland # dlopen: libwayland-client.so.0（only need Wayland session）
          ]
        );
      };
    };
}

