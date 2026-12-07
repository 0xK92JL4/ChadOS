{ pkgs, ... }:
{
  services.xserver = {
    enable = true;
    windowManager.dwm.enable = true;
    displayManager.startx.enable = true;
  };

  environment.systemPackages = with pkgs; [
    dmenu dunst numlockx st svkbd unclutter
    xbindkeys xclip xwallpaper xrandr xrdb xset xsetroot setxkbmap
  ];
}
