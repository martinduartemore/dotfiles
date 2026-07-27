{
  pkgs,
  lib,
  config,
  ...
}:
# bash is the login shell on Linux; on macOS zsh is used instead.
lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) {
  programs.bash = {
    enable = true;

    historySize = 10000;
    historyFileSize = 10000;
    historyControl = [ "ignoreboth" ];
    historyIgnore = [
      "ls"
      "cd"
    ];

    shellOptions = [
      "autocd"
      "cdspell"
      "checkwinsize"
      "cmdhist"
      "extglob"
      "globstar"
      "histappend"
      "histreedit"
    ];

    # Prompt and functions are read verbatim from bash/ (avoids escaping their
    # ${...} in a nix string, and keeps those files editable).
    initExtra = ''
      export HISTTIMEFORMAT='(%F %T) '

      # Re-export here (not just via home.sessionVariables/~/.profile) because
      # a plain new terminal spawns a non-login bash shell, which never reads
      # ~/.profile - only ~/.bashrc. Without this, GNOME's gcr-ssh-agent
      # (systemd-level) wins the SSH_AUTH_SOCK race instead of Bitwarden.
      export SSH_AUTH_SOCK="${config.home.sessionVariables.SSH_AUTH_SOCK}"

      ${builtins.readFile ../../bash/prompt}
      ${builtins.readFile ../../bash/functions}

      [ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
      [ -f "$HOME/.bashrc.local" ] && source "$HOME/.bashrc.local"
    '';
  };
}
