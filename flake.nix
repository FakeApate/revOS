{
    description = "Forensic OS for Dell 7050";

    inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";
    };

    outputs = { self, nixpkgs }: {
    nixosConfigurations.forensic-os = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ ./configuration.nix ];
    };
    };
}