{ pkgs, lib, ... }: {
  # Nix settings — nix-darwin に /etc/nix/nix.conf を管理させる
  # (Determinate Nix を使う場合はこの Mac では `nix.enable = false` に戻すこと)
  nix.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # unfree パッケージは個別に許可する (allowUnfree = true で全許可にはしない)
  # NOTE: flake.nix の home-manager.useGlobalPkgs = true により home.nix 側にも効く
  nixpkgs.config.allowUnfreePredicate = pkg:
    # attr 名ではなく `lib.getName pkg` の値 (通常は pname) を並べる。
    # 確認手順は nix/README.md「CLI ツールの追加」の注記を参照
    builtins.elem (lib.getName pkg) [
      "1password-cli" # attr: _1password-cli
    ];

  # System-level packages (migrated from Homebrew + mise)
  environment.systemPackages = with pkgs; [
    # Core CLI tools
    fd
    ripgrep-all
    jq
    sd
    tree
    wget
    htop
    pv
    nmap

    # Editor
    neovim

    # LSP servers (Claude Code typescript-lsp plugin / Neovim で利用)
    typescript-language-server
    typescript # tsc CLI 用 (LSP は同梱 typescript を fallback 利用するため plugin 動作には必須でない)

    # Fuzzy finder & TUI tools
    fzf
    lazygit
    eza

    # Git ecosystem
    git
    gitui
    delta
    gh
    lefthook

    # Development tools
    ansible
    automake
    awscli2
    bison
    doxygen
    dprint
    (flyctl.overrideAttrs (old: {
      checkFlags = map (
        flag: if lib.hasPrefix "-skip=" flag then "${flag}|TestVersionWithoutHostname" else flag
      ) old.checkFlags;
    })) # Fly.io デプロイ CLI
    pandoc
    plantuml
    shellcheck
    sqlc

    # Networking
    cloudflared
    httpie
    iperf3
    inetutils # telnet
    tcptraceroute
    wrk
    # squid - not available on aarch64-darwin, kept in Homebrew

    # Database
    mysql84
    postgresql_18

    # Python ecosystem
    uv
    poetry
    python3Packages.virtualenv
    python3Packages.docutils

    # Shell & terminal
    starship
    tmux
    zoxide
    zsh-history-substring-search

    # Security & crypto
    _1password-cli # `op` CLI (desktop app は Homebrew cask "1password" 側で管理)
    gnupg
    oath-toolkit

    # AI
    bun
    codex
    opencode
    nodejs # Codex MCP servers (context7, playwright) の npx 用

    # Other tools
    ghq
    gifsicle
    mas
    mise # Node.js など複数ランタイムのバージョン管理
    scrcpy
    direnv
  ];

  # Locale
  environment.variables = {
    LANG = "ja_JP.UTF-8";
    LC_ALL = "ja_JP.UTF-8";
  };

  # Hostname (declaratively managed — sets macOS HostName / LocalHostName / ComputerName)
  networking.hostName = "kanade0404";
  networking.localHostName = "kanade0404";
  networking.computerName = "kanade0404";

  # User
  system.primaryUser = "kanade0404";
  users.users.kanade0404 = {
    name = "kanade0404";
    home = "/Users/kanade0404";
  };

  # Shell
  programs.zsh.enable = true;

  # Nix GC は nix-darwin 側で管理 (必要に応じて nix.gc.* を追加)

  # Import sub-modules
  imports = [
    ./modules/homebrew.nix
  ];

  # Used for backwards compatibility
  system.stateVersion = 5;
}
