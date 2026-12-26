{
  osConfig ? null,
  ...
}:

{
  home.username = if osConfig != null then osConfig.users.users.suu.name else "suu";
  home.homeDirectory = if osConfig != null then osConfig.users.users.suu.home else "/home/suu";

  imports = [
    ../suu/base

    ../suu/defaults.nix
    ../suu/fonts
    ../suu/stylix
    ../suu/catppuccin.nix
    ../suu/wallpapers.nix

    ../suu/security/ssh

    ../suu/services/udiskie

    ../suu/desktop/niri
    ../suu/desktop/gtk
    ../suu/desktop/qt
    ../suu/desktop/noctalia
    ../suu/desktop/im

    ../suu/programs/android-tools
    ../suu/programs/bat
    ../suu/programs/bruno
    ../suu/programs/chatgpt
    ../suu/programs/copyq
    ../suu/programs/dasel
    ../suu/programs/devenv
    ../suu/programs/direnv
    ../suu/programs/dotnvim
    ../suu/programs/duf
    ../suu/programs/dust
    ../suu/programs/eza
    ../suu/programs/fastfetch
    ../suu/programs/fd
    ../suu/programs/fish
    ../suu/programs/fzf
    ../suu/programs/gh
    ../suu/programs/git
    ../suu/programs/gpg
    ../suu/programs/jq
    ../suu/programs/kitty
    ../suu/programs/lazygit
    ../suu/programs/matugen
    ../suu/programs/mosh
    ../suu/programs/opencode
    ../suu/programs/ouch
    ../suu/programs/procs
    ../suu/programs/qimgv
    ../suu/programs/ripgrep
    ../suu/programs/spotify
    ../suu/programs/starship
    ../suu/programs/steam
    ../suu/programs/tealdeer
    ../suu/programs/telegram
    ../suu/programs/veracrypt
    ../suu/programs/wakatime
    ../suu/programs/yazi
    ../suu/programs/yq
    ../suu/programs/zcode
    ../suu/programs/zen-browser
    ../suu/programs/zoxide

    # -------------------------

    ./settings.nix

    ./impermanence.nix

    ./desktop/niri
    ./desktop/noctalia
  ];

  dotnix.configurations = {
    common-sops.enable = true;
  };

  home.stateVersion = "26.05";
}
