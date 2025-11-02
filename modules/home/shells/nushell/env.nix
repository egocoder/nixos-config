{ ... }:
{
  # Define variáveis de ambiente específicas para o Nushell
  programs.nushell.environmentVariables = {
    TERMINAL = "wezterm";
    EDITOR = "hx";
    PAGER = "less";
  };

  # Adiciona definições customizadas ao config.nu
  programs.nushell.extraConfig = ''
      # --- Definições Customizadas ---

      def "l." [] { eza -a | where name =~ "^\\." }

      def psg [
        pattern: string # O padrão para buscar
      ] {
        ^ps aux | where COMMAND !~ 'grep' | where COMMAND =~ $pattern
      }

      def G [
        pattern: string # O padrão para buscar
      ] {
        where $it =~ $pattern
      }

      def L [] { view }

      # CORREÇÃO: 'mkdir' como uma função que sempre usa '-p'
      # e passa o restante dos argumentos (...$args) para o comando externo (^mkdir).
      def mkdir [...args] {
        ^mkdir -p ...$args
      }
    '';
  }
