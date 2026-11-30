{ config, ... }:
{
  programs.bash = {
    enable = true;

      profileExtra = ''
        if [ -f "$HOME/.config/vite-plus/env" ]; then
          . "$HOME/.config/vite-plus/env"
        fi

        if [ -d "$HOME/bin" ] ; then
            PATH="$HOME/bin:$PATH"
        fi

        if [ -d "$HOME/.local/bin" ] ; then
            PATH="$HOME/.local/bin:$PATH"
        fi
      '';
  };
}
