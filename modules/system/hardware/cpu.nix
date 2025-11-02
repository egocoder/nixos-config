{
  # Philosophy: Módulo simples para gerenciamento dinâmico do CPU.

  services.auto-cpufreq.enable = true;

  # CORREÇÃO: Estrutura aninhada para refletir o INI
  services.auto-cpufreq.settings = {
    governor = { # <--- Esta linha cria a seção [governor]
      governor = "performance"; # <--- Esta linha define a chave dentro da seção
    };
  };
}
