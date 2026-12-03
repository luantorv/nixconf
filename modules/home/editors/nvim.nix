# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ config, pkgs, globalVars, ... }:

{
  programs.neovim = {
    enable = true;
    package = pkgs.neovim-unwrapped;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # LSP Servers
    extraPackages = with pkgs; [
      curl
      gcc
      tree-sitter
	    nixd					                # Nix
	    pyright					              # Python
	    rust-analyzer				          # Rust
	    typescript-language-server	  # JS/TS
	    vscode-langservers-extracted  # HTML/CSS/JSON/ESLint
	    texlab					              # LaTeX
      lazygit
      onefetch
      ripgrep
      fd
    ];

    plugins = with pkgs.vimPlugins; [
      # Syntax highlighting
      nvim-treesitter.withAllGrammars

      # Autocomplete engine and its sources
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      luasnip
      cmp_luasnip

      # TabLine
      bufferline-nvim
      nvim-web-devicons

      # LSP
      nvim-lspconfig
      lspkind-nvim

      # Mini-map
      (codewindow-nvim.overrideAttrs (old: {
        # Its optional semantic highlighting still imports the removed
        # nvim-treesitter legacy Lua API.
        dependencies = [ ];
        postPatch = (old.postPatch or "") + ''
          substituteInPlace lua/codewindow/highlight.lua \
            --replace-fail 'if config.use_treesitter then' 'if false then'
        '';
      }))

      # Git integration
      lazygit-nvim
      gitsigns-nvim

      # Home Page & Projects
      telescope-nvim
      telescope-project-nvim
      alpha-nvim
      plenary-nvim

      # Err/Warn Toggle
      trouble-nvim
    ];

    initLua = ''
      _G.NixVars = {
        black     = "${config.colors.black}",
        white     = "${config.colors.white}",
        grey      = "${config.colors.grey}",
        darkblue  = "${config.colors.darkblue}",
        lightblue = "${config.colors.lightblue}",
        green     = "${config.colors.green}",
        sand      = "${config.colors.sand}",
        red       = "${config.colors.red}",
        lavanda   = "${config.colors.lavanda}",
        
        username  = "${globalVars.username}"
      }

      -- Options
      ${builtins.readFile ./lua/options.lua}

      -- Lista de servidores LSP
      ${builtins.readFile ./lua/LSPs.lua}

      -- Keybinds
      ${builtins.readFile ./lua/keybinds.lua}

      -- Git Integration
      ${builtins.readFile ./lua/git.lua}

      -- Color Theme
      ${builtins.readFile ./lua/theme.lua}

      -- MiniMap
      ${builtins.readFile ./lua/minimap.lua}

      -- Project Management (Telescope)
      ${builtins.readFile ./lua/telescope.lua}

      -- Home Page (OneFetch)
      ${builtins.readFile ./lua/onefetch.lua}

      -- Explorador de archivos
      ${builtins.readFile ./lua/netrw.lua}
      
      -- Tabline
      ${builtins.readFile ./lua/tabline.lua}

      -- Syntax Highlighting (Treesitter)
      ${builtins.readFile ./lua/treesitter.lua}

      -- Autocomplete (nvim-cmp)
      ${builtins.readFile ./lua/autocomplete.lua}
    '';
  };
}