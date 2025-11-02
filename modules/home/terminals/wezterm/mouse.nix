-- mouse.nix
-- Mouse — clean and minimal
config.mouse_bindings = {
  {
    event = { Up = { streak = 1, button = "Left" } },
    mods = "NONE",
    action = wezterm.action.CompleteSelectionOrOpenLinkAtMouseCursor("Clipboard"),
  },
}
