{
  # Philosophy: Módulo simples para otimizar o initrd.
  
  boot.initrd = {
    # Usa systemd no initrd para inicialização paralela de dispositivos.
    systemd.enable = true; 
  };
}
