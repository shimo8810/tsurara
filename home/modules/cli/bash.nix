{ config, ... }:
{
  # zsh configuration
  programs.bash = {
    # zprof.enable = true;
    enable = true;

      profileExtra = ''
        if [ -f "$HOME/.config/vite-plus/env" ]; then
          . "$HOME/.config/vite-plus/env"
        fi
      '';
  };
}
