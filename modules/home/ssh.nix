{ pkgs, ... }:
# ~/.ssh/config is left user-managed (OrbStack/SkyPilot add order-sensitive
# includes). The Bitwarden desktop SSH agent is wired via SSH_AUTH_SOCK.
# On Linux, Bitwarden is installed via snap, which sandboxes its socket path.
{
  home.sessionVariables.SSH_AUTH_SOCK =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "/Users/martin/.bitwarden-ssh-agent.sock"
    else
      "$HOME/snap/bitwarden/current/.bitwarden-ssh-agent.sock";
}
