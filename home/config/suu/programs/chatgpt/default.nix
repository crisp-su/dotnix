{
  inputs,
  options,
  pkgs,
  lib,
  ...
}:

lib.mkMerge [
  {
    home.packages = [
      inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.chatgpt
    ];
  }

  (lib.optionalAttrs (options.home ? persistence) {
    home.persistence."/persist" = {
      directories = [
        ".codex"
        ".config/Codex"
        ".local/state/codex"
        ".cache/Codex"
        ".cache/codex-runtimes"
      ];
    };
  })
]
