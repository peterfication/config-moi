# List packages installed in system profile. To search by name, run:
# $ nix search nixpkgs <query>
{ pkgs, pkgsUnstable }:
with pkgs; [
  icu
  openssl

  # See ~/.config/zsh/tools/postgresql.zsh for how to use these.
  postgresql_16
  postgresql_17
  postgresql_18
  pkgsUnstable.postgresql_19
  redis

  pkgsUnstable.aerospace # https://github.com/nikitabobko/AeroSpace
  age # https://github.com/FiloSottile/age
  aerc # https://aerc-mail.org/
  arp-scan # https://github.com/royhills/arp-scan
  bat # https://github.com/sharkdp/bat
  bitwarden-cli # https://github.com/bitwarden/clients
  catimg # https://github.com/posva/catimg
  chafa # https://github.com/hpjansson/chafa
  chezmoi # https://www.chezmoi.io
  colima # https://github.com/abiosoft/colima
  csvlens # https://github.com/ys-l/csvlens
  curl
  pkgsUnstable.delta # https://github.com/dandavison/delta
  direnv # https://github.com/direnv/direnv
  docker
  dotnet-runtime_10
  duckdb # https://github.com/duckdb/duckdb
  e2fsprogs # https://e2fsprogs.sourceforge.net/ mkfs.ext4 for the OpenShell VM driver
  eza # https://github.com/eza-community/eza
  fd # https://github.com/sharkdp/fd
  ffmpeg # https://ffmpeg.org/
  fpp # https://github.com/facebook/pathpicker
  fzf # https://github.com/junegunn/fzf
  pkgsUnstable.gh # https://cli.github.com/
  pkgsUnstable.ghostty-bin # https://github.com/ghostty-org/ghostty
  pkgsUnstable.grype # https://github.com/anchore/grype
  imagemagick # https://github.com/imagemagick/imagemagick
  iterm2 # https://github.com/gnachman/iTerm2
  jjui # https://github.com/idursun/jjui
  jq # https://github.com/jqlang/jq
  jujutsu # https://jj-vcs.github.io/jj/latest/
  just # https://github.com/casey/just
  # pkgsUnstable.lazygit # https://github.com/jesseduffield/lazygit - in mise
  pkgsUnstable.lazydocker # https://github.com/jesseduffield/lazydocker
  pkgsUnstable.lefthook # https://github.com/evilmartians/lefthook
  lnav # https://github.com/tstack/lnav
  lua5_1 # https://www.lua.org/
  luarocks # https://github.com/luarocks/luarocks
  mergiraf # https://mergiraf.org
  pkgsUnstable.mise # https://github.com/jdx/mise
  mpv # https://github.com/mpv-player/mpv
  ncftp # https://www.ncftp.com/ncftp/
  natscli # https://nats.io/
  nats-server # https://nats.io/
  nmap  # https://nmap.org/
  pam-reattach # https://github.com/fabianishere/pam_reattach
  _1password-cli # https://developer.1password.com/docs/cli/
  _1password-gui
  # pkgsUnstable.neovim # https://github.com/neovim/neovim - in mise
  peco # https://github.com/peco/peco interactive grep
  rclone # https://rclone.org/
  pkgsUnstable.resterm # https://github.com/unkn0wn-root/resterm
  restic # https://github.com/restic/restic
  ripgrep # https://github.com/BurntSushi/ripgrep
  samba # https://gitlab.com/samba-team/samba
  # pkgsUnstable.sshfs # https://github.com/libfuse/sshfs => Brewfile fuse-t
  sshs # https://github.com/quantumsheep/sshs
  starship # https://github.com/starship/starship
  pkgsUnstable.tmux # https://github.com/tmux/tmux
  tree-sitter # https://github.com/tree-sitter/tree-sitter
  pkgsUnstable.trivy # https://github.com/aquasecurity/trivy
  extract_url # https://www.memoryhole.net/~kyle/extract_url/
  ueberzugpp # https://github.com/jstkdng/ueberzugpp
  pkgsUnstable.uv # https://github.com/astral-sh/uv
  vim
  pkgsUnstable.yazi # https://github.com/sxyazi/yazi
  watch
  wget
  pkgsUnstable.whosthere # https://github.com/ramonvermeulen/whosthere
  wireshark # https://www.wireshark.org/
  xld # https://tmkk.undo.jp/xld/index_e.html
  yq-go # https://github.com/mikefarah/yq
  zoxide # https://github.com/ajeetdsouza/zoxide

  # Container tooling
  dive # https://github.com/wagoodman/dive (Docker image inspection)
  pkgsUnstable.podman # https://github.com/containers/podman
  pkgsUnstable.podman-compose # https://github.com/containers/podman-compose
  pkgsUnstable.podman-tui # https://github.com/containers/podman-tui
]
