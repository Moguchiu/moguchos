{
  pkgs,
  username,
  ...
}:

let
  inherit (import ./variables.nix) gitUsername;
in
{
  users.users = {
    "${username}" = {
      homeMode = "755";
      isNormalUser = true;
      description = "${gitUsername}";
      extraGroups = [
        "audio"
        "video"
        "render"
        "networkmanager"
        "wheel"
        "libvirtd"
        "scanner"
        "lp"
        "input" 
        "disk"
        "docker"
      ];
      shell = pkgs.zsh;
      ignoreShellProgramCheck = true;
      #packages = with pkgs; [
      #];
    };
   };
}
