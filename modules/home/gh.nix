{ pkgs, ... }:
{
  # hosts.yml holds the tokens and stays gh's own.
  programs.gh = {
    enable = true;
    # git authenticates through osxkeychain, not gh.
    gitCredentialHelper.enable = false;
    settings = {
      # Linux hosts get git keys over SSH (lent by Hive); macOS uses the keychain.
      git_protocol = if pkgs.stdenv.hostPlatform.isDarwin then "https" else "ssh";
      prompt = "enabled";
      aliases.co = "pr checkout";
    };
  };
}
