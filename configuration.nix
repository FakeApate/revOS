{ config, pkgs, ... }:

{
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    system.stateVersion = "23.11";

    networking.hostName = "forensic-os";
    networking.firewall.enable = true;
    networking.firewall.allowedTCPPorts = [ 3389 ];
    services.xrdp.enable = true;
    services.xrdp.defaultWindowManager = "xfce";
    boot.kernelParams = [ "ro" ];
    users.mutableUsers = false;
    users.users.root.password = "forensic";

    fileSystems."/projects" = {
    device = "/dev/sdX";
    fsType = "ext4";
    options = [ "defaults" "rw" ];
    };

    environment.systemPackages = with pkgs; [
    ghidra radare2 cutter binwalk volatility3
    wireshark strace ltrace gdb pwndbg 
    sleuthkit foremost testdisk nmap
    ];

    services.getty.autoLogin.enable = true;
    services.getty.autoLogin.user = "project_manager";
}
