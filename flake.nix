{
    inputs.nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    outputs = {
        self,
        nixpkgs,
    }: let
        system = "x86_64-linux";
        pkgs = import nixpkgs { inherit system; };
    in {
        apps.${system}.default = let
            neovimApp = pkgs.writeShellApplication {
                name = "neovim";
                runtimeInputs = [ pkgs.neovim pkgs.fzf];
                text = ''
                    nvim -u /home/papakallo/projects/nvim_config/init.lua "$@"
                '';
            };
        in {
            type = "app";
            program = "${neovimApp}/bin/neovim";
        };
    };
}
