{
  pkgs,
  inputs,
  ...
}: {
  programs._1password-gui.enable = true;
  services.nordvpn.enable = true;

  environment.systemPackages = with pkgs; [
    mako

    xtool
    swift
    swiftpm

    fd
    runapp
    hyprpolkitagent
    hyprshutdown

    # krita
    hyprpicker
    fuzzel

    rustc
    cargo
    gcc
    gnumake
    cmake

    inputs.mevim.packages.x86_64-linux.default
    inputs.meshell.packages.x86_64-linux.default
    inputs.metemplate.packages.x86_64-linux.default

    nasm
    lazygit
    uv
    teams-for-linux
    libnotify
    obs-studio
    davinci-resolve
    mpv
    pkg-config
    anki

    wl-clipboard
    cursor-clip

    tree

    nautilus

    (python3.withPackages (python-pkgs: [
      python-pkgs.psutil
    ]))
  ];
}
