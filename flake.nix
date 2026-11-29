{
  description = "C++ development flake using llvm-clang suit.";
  inputs = {
    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = { self, nixpkgs-unstable }:
  let 
    system = "x86_64-linux";
    pkgs = nixpkgs-unstable.legacyPackages.${system};
  in
  {
    devShells.${system}.default = pkgs.mkShell.override { stdenv = pkgs.clangStdenv; } 
    {
      name = "cpp";
      packages = with pkgs; [
        # Cplusplus tools.
        cmake
        ninja
        clang-tools
        valgrind
        lldb

        # Cplus plus Libraries.
        boost
        
        # Nix tools.
        nixd
        nil
      ];
      shellHook = ''
        clang++ --version
      '';
    };
  };
}
