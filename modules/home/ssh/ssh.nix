{ userConfig, ... }:
{
  # Simple modules. Clear meanings. Growth without chaos.
  # This module configures the SSH agent and client for seamless, secure authentication.

  # --- GPG Agent as SSH Agent ---
  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;
  };

  # --- SSH Client Configuration ---
  programs.ssh = {
    enableDefaultConfig = true;

    matchBlocks."all-hosts" = {
      identityFile = [
        userConfig.sshKey
      ];
      addKeysToAgent = "yes";
      identitiesOnly = true;
      hosts = "*";
    };
  };
}
