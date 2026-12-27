{
  lib,
  username,
  inputs,
  host,
  config,
  pkgs,
  ...
}:

let
  inherit (import ../hosts/${host}/variables.nix)
    browser
    terminal
    extraMonitorSettings
    keyboardLayout
  ;
  #crtShader = "${inputs.hyprCRT-shader.packages.${pkgs.stdenv.hostPlatform.system}.default}/share/hyprCRT/crt.frag";
  #crtShader = "~/moguchos/config/shader/common.frag";

  in
with lib;
{

  
  systemd.user.targets.hyprland-session.Unit.Wants = [ "xdg-desktop-autostart.target" ];
  wayland.windowManager.hyprland = {
    enable = true;
    
    /*configType = "lua";
    extraLuaFiles = {
      "crt-shader" = {
        autoLoad = true;
        content = ''
          hl.config({
            decoration = {
              screen_shader = "${crtShader}",
            },
            debug = {
              vfr = false,
              damage_tracking = 0,
            },
        
          })
        '';
      };    
    };*/

    xwayland.enable = true;
    systemd.enable = true;
    #package = null;
    #portalPackage = null;
    
     extraConfig = builtins.readFile ./hyprland.lua;

  };
}
