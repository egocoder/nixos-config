{
  programs.nushell.shellAliases = {
    # --- System Management ---
    nixcfg = "cd ~/nixos-config";
    sw = "sudo nixos-rebuild switch --flake ~/nixos-config";
    upd = "sudo nixos-rebuild switch --flake ~/nixos-config --upgrade";

    # --- Home Manager Workflow ---
    hms = "home-manager switch --flake ~/nixos-config";
    hmu = "home-manager update --flake ~/nixos-config";
    hmn = "home-manager news";

    # --- Nix Ecosystem ---
    "nix-gc" = "nix-collect-garbage";
    "nix-gcroots" = "nix-collect-garbage -d";

    # --- Sudo & Permissions ---
    s = "sudo";

    # --- Tool Replacements ---
    ls = "eza --icons";
    cat = "bat";
    y = "yazi";
    se = "sudoedit";
    top = "btop";

    # --- File & Directory Management ---
    la = "eza -a --icons";
    ll = "eza -l --icons";
    #mkdir = "mkdir -p";

    # --- Editor Workflow ---
    z = "zeditor";
    v = "nvim";

    # --- Git Workflow ---
    gs = "git status";
    ga = "git add";
    gc = "git commit";
    gp = "git push";
    gd = "git diff";
    gl = "git log --oneline --graph --decorate";

    # --- Navigation ---
    ".." = "cd ..";
    "..." = "cd ../..";
    "...." = "cd ../../..";

    # --- Networking ---
    myip = "curl ifconfig.me";
  };
}
