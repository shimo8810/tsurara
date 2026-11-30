{ config, pkgs, isWayland, ... }:
let
  copyCommand =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "pbcopy"
    else if isWayland then
      "wl-copy"
    else
      "xclip -selection clipboard";
in
{
  programs.zellij = {
    enable = true;

    settings = {
      theme = "tokyo-night-storm";
      show_startup_tips = false;
      default_layout = "compact";
      pane_frames = false;
      copy_command = copyCommand;
      default_shell = "${config.programs.zsh.package}/bin/zsh";

      # keybinds._props.clear-defaults = true;
      keybinds.shared_except = {
        _args = [ "locked" ];
        _children = [
          {
            bind = {
              _args = [ "Ctrl Shift t" ];
              NewTab = { };
            };
          }
          {
            bind = {
              _args = [ "Ctrl Tab" ];
              GoToNextTab = { };
            };
          }
          {
            bind = {
              _args = [ "Ctrl Shift Tab" ];
              GoToPreviousTab = { };
            };
          }
        ];
      };
    };
  };
}
