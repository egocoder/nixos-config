{
  hostname = "yourhostname";     # System hostname
  username = "yourusername";     # Main user
  gpuVendor = "nvidia";    # GPU type: "nvidia", "amd", or "intel"

  # WARNING ONLY TESTED WITH NVIDIA DRIVERS

  user = {
      name = "username";
      email = "username@gmail.com";
      sshKey = "~/.ssh/id_ed25519_github";
    };
  }

}
