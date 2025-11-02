{ pkgs, ... }:

{
  
  programs.spotify-player = {
    enable = true;
    
    settings = {
      copy_command = "wl-copy";
      audio_cache = true;
      normalization = false;

      device = {
        name = "loom"; # Mude para o nome do seu dispositivo
        # type = "speaker";
        # volume = 100;
      };

    };

    keymaps = [
      { command = "NextTrack"; key_sequence = "g n"; }
      { command = "PreviousTrack"; key_sequence = "g p"; }
      { command = "Search"; key_sequence = "C-c C-x /"; }
      { command = "ResumePause"; key_sequence = "M-enter"; }
      { command = "None"; key_sequence = "q"; }
    ];

    actions = [
      { action = "GoToArtist"; key_sequence = "g A"; }
      { action = "GoToAlbum"; key_sequence = "g B"; target = "PlayingTrack"; }
      { action = "ToggleLiked"; key_sequence = "C-l"; }
    ];

  };
}
