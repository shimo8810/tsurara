{ pkgs, ... }:

{
  imports = [
    ./antigravity.nix
    ./aws.nix
    ./bash.nix
    ./bat.nix
    ./claude_code.nix
    ./git.nix
    ./helix.nix
    ./herdr.nix
    ./jq.nix
    ./neovim
    ./tmux
    ./yazi.nix
    ./zellij.nix
    ./zoxide.nix
    ./zsh
  ];

  home.packages = with pkgs; [
    bottom
    duf
    dust
    fd
    ffmpeg
    fzf
    gh
    go-task
    hyperfine
    lsd
    monolith
    # nvtopPackages.full
    nvtop
    poppler
    resvg
    ripgrep
    todoist
    tree
    wl-clipboard
    xclip
    yt-dlp
  ];

}
