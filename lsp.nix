{ config, lib, pkgs, ... }:

let
  cfg = config.programs.nixvim;
  flakePath = cfg.nixosFlakePath;
in
{
  options.programs.nixvim.nixosFlakePath = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = "Path to NixOS flake for nixd completion. null disables NixOS option completion.";
  };

  config.programs.nixvim = {
    plugins = {
      lsp = {
        enable = true;
        servers.nixd = {
          enable = true;
          settings = {
            formatting.command = [ "alejandra" ];
            nixpkgs.expr = "import <nixpkgs> {}";
          } // lib.optionalAttrs (flakePath != null) {
            options.nixos.expr = ''(builtins.getFlake "${flakePath}").nixosConfigurations.fw13.options'';
          };
        };
        servers.ts_ls.enable = true;
        servers.html.enable = true;
        servers.cssls.enable = true;
        servers.eslint.enable = true;
      };

      conform-nvim = {
        enable = true;
        settings = {
          format_on_save = {
            timeout_ms = 500;
            lsp_fallback = true;
          };
          formatters_by_ft.nix = [ "alejandra" ];
          formatters_by_ft.html = [ "prettierd" ];
          formatters_by_ft.css = [ "prettierd" ];
          formatters_by_ft.javascript = [ "prettierd" ];
          formatters_by_ft.typescript = [ "prettierd" ];
          formatters_by_ft.json = [ "prettierd" ];
        };
      };
    };

    extraPackages = with pkgs; [ alejandra prettierd ];
  };
}
