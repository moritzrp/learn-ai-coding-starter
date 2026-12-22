{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  # Search packages: https://search.nixos.org/packages
  packages = with pkgs; [
	uv    
	go
	bootdev-cli
  ];

  shellHook = ''
  	uv sync
  '';
}
