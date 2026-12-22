{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true; # discord

  environment.systemPackages = with pkgs; [

    # Tools
    curl
    ffmpeg
    htop
    moreutils
    psmisc
    tree
    unzip
    yt-dlp
    zip
    zoxide

    # Applications
    anki
    discord
    firefox
    inkscape
    keepassxc
    libreoffice
  ];
}
