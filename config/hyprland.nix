{
  lib,
  username,
  host,
  config,
  ...
}:

let
  inherit (import ../hosts/${host}/variables.nix)
    browser
    terminal
    extraMonitorSettings
    keyboardLayout
    ;
in
with lib;
{

  home.packages = with pkgs; [
    # Указываем путь к собранному бинарнику
    # Замените /path/to/ на ваш реальный путь
    (pkgs.writeShellScriptBin "hypr-crt-control" ''
      exec ./shader/hyprland-crt-shader "$@"
    '')
  ];

  systemd.user.targets.hyprland-session.Unit.Wants = [ "xdg-desktop-autostart.target" ];
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua"; # Важно! Указываем, что используем Lua

    # Добавляем наш шейдер и настройки через extraLuaFiles
    extraLuaFiles = {
      "crt-shader" = {
        autoLoad = true; # Файл будет загружен автоматически
        content = ''
          -- Указываем путь к шейдеру. 
          -- Hyprland будет искать его по этому пути.
          hl.config({
            decoration = {
              screen_shader = "./shader/crt.frag"
            },
            debug = {
              damage_tracking = 0
            },
            misc = {
              vfr = false
            }
          })
        '';
      };
    };


    xwayland.enable = true;
    systemd.enable = true;
    #package = null;
    #portalPackage = null;
    
     extraConfig = builtins.readFile ./hyprland.lua;

  };
}
