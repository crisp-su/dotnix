{
  networking.hostName = "taco";

  imports = [
    ./hardware-configuration.nix
    ./nixpkgs.nix
    ./packages.nix
    ./users.nix
    ./impermanence.nix
    ./stylix

    ./hardware/graphics
    ./hardware/bluetooth
    ./hardware/trackpoint

    ./security/ssh

    ./services/auto-cpufreq
    ./services/ssh
    ./services/keyd
    ./services/udisks2

    ./desktop/ly
    ./desktop/niri

    ./programs/nix-ld
    ./programs/fish
    ./programs/gnupg
    ./programs/steam
    ./programs/gamemode
  ];

  dotnix.templates.general-laptop.enable = true;

  dotnix.configurations = {
    common-sops.enable = true;
    common-docker.enable = true;
    desktop-comps.enable = true;
  };

  time.timeZone = "Asia/Shanghai";

  i18n.defaultLocale = "en_US.UTF-8";

  system.stateVersion = "25.11";
}
