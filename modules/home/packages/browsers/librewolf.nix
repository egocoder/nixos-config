# modules/home/packages/browsers/librewolf.nix
{ pkgs, ... }:
let
  # Import shared browser settings (like extensions)
  common = import ./common.nix { inherit pkgs; };
in
{
  programs.librewolf = {
    enable = true;
    languagePacks = [ "en-US" "pt-BR" ];

    profiles.default = {
      isDefault = true;
      name = "default";

      # Use the shared list of extensions
      extensions.packages = common.extensions;

      # === Significado Claro: Configurações Declarativas ===
      # Adicionando preferências comuns para privacidade e usabilidade.
      settings = {
        # --- Sessão & Startup ---
        "browser.startup.page" = 3; # Restaurar sessão anterior

        # --- Privacidade Reforçada ---
        "privacy.trackingprotection.enabled" = true;     # Proteção contra rastreamento (Padrão, mas explícito)
        "privacy.resistFingerprinting" = true;         # Resistir a fingerprinting (Padrão, mas explícito)
        "privacy.firstparty.isolate" = true;           # Isolar cookies/dados por site de origem
        "privacy.query_stripping.enabled" = true;      # Remover parâmetros de rastreamento de URLs
        "dom.security.https_only_mode" = true;         # Forçar HTTPS sempre que possível
        "network.trr.mode" = 2;                        # Preferir DNS-over-HTTPS (DoH)
        "network.trr.uri" = "https://cloudflare-dns.com/dns-query"; # Provedor DoH (Ex: Cloudflare)
        "beacon.enabled" = false;                      # Desabilitar envio de 'pings' de diagnóstico

        # --- Desabilitar Recursos (Menos 'Bloat') ---
        "extensions.pocket.enabled" = false;           # Desabilitar integração com Pocket
        "identity.fxaccounts.enabled" = false;         # Desabilitar integração com Contas Firefox
        "browser.newtabpage.activity-stream.feeds.telemetry" = false; # Sem telemetria na nova aba
        "toolkit.telemetry.enabled" = false;           # Desabilitar telemetria geral
        "browser.safebrowsing.phishing.enabled" = true; # Manter proteção contra phishing (importante)
        "browser.safebrowsing.malware.enabled" = true; # Manter proteção contra malware (importante)

        # --- UI & Temas ---
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true; # Necessário para Stylix (userChrome/userContent)
       # "svg.context-properties.content.enabled" = true; # Permite que Stylix tinja ícones SVG

        # --- Pesquisa ---
        "browser.search.region" = "BR";                # Definir região de pesquisa
        "browser.search.suggest.enabled" = false;      # Desabilitar sugestões de pesquisa (privacidade)
        "browser.urlbar.speculativeConnect.enabled" = false; # Não pré-conectar a URLs sugeridas
      };

      # === Significado Claro: Motor de Busca Padrão ===
      search = {
        default = "ddg";
        force = true;
        engines = {
          "google".metaData.hidden = true;
          "amazon.com".metaData.hidden = true;
          "bing".metaData.hidden = true;
          "ebay".metaData.hidden = true;
          "wikipedia".metaData.hidden = true;

          "ddg" = {
            urls = [{ template = "https://duckduckgo.com/?q={searchTerms}"; }];
            icon = "https://duckduckgo.com/favicon.ico";
            updateInterval = 24 * 60 * 60 * 1000; # 1 dia
            definedAliases = [ "@ddg" ];
            metaData.hidden = false;
          };
        };
      };
      
    };
  };
}
