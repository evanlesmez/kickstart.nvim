# Neovim Config

Personal Neovim configuration guided by [Handmade Network values](https://handmade.network/values): low startup and runtime latency, explicit behavior over magic, no autocomplete crutch, and direct CLI tools over heavyweight editor wrappers.  
Touch this config only when something concretely lags, breaks, or creates friction, and prefer deleting a plugin or writing a small Lua module over adding dependencies.  

## Layout

- `init.lua`: Core options, keymaps, autocommands, and main plugin specs (`telescope`, `nvim-lspconfig`/`mason`, `conform`, `mini.nvim`, `nvim-treesitter`, `oil.nvim`, `which-key`, `cyberdream`, `love2d`).  
- `lua/autoreload.lua`: Reloads buffers automatically on `FocusGained` and `BufEnter`.  
- `lua/plugins/debug.lua`: `nvim-dap` and `nvim-dap-ui` for PHP Xdebug (port 9003), Python, and Go.  
- `lua/plugins/gitsigns.lua`: Gutter diff signs and buffer hunk actions.  
- `lua/plugins/indent_line.lua`: Indentation and scope guide lines tuned for `cyberdream`.  
- `lua/plugins/lint.lua`: Runs project-local `./vendor/bin/phpcs` on `BufEnter` and `BufWritePost`.  

## Environment Requirements

- Neovim 0.11+ (tested on 0.12.6).  
- Core CLI tools: `git`, `make`, `rg` (ripgrep), `unzip`, and a C compiler (`gcc` or `cc`) for `telescope-fzf-native` and Treesitter parsers.  
- A Nerd Font in the terminal (controlled by `vim.g.have_nerd_font`).  
- Optional language extras: `rust-src` from the OS package manager for `rust-analyzer`, `love` for `love2d.nvim`, `./vendor/bin/phpcs` per PHP project, and WP-CLI stubs for `intelephense`:  

```sh
mkdir -p ~/.local/share/php-stubs && cd ~/.local/share/php-stubs
COMPOSER_HOME=$(mktemp -d) composer require php-stubs/wp-cli-stubs
```

## Core Workflow Primitives

### Quickfix List and `:grep`

- Populate matches with `:grep <pattern>` (backed by `rg --vimgrep --smart-case`) or press `<C-q>` inside Telescope `<leader>sg` to send results to the quickfix list.  
- Jump between entries with `]q` and `[q`, and toggle the window with `:copen` and `:cclose`.  
- Run project-wide refactors across matched files with `:cfdo %s/old/new/gc | update`.  

### `:make`

- Point `:setlocal makeprg=...` at the project build or test command (`make`, `./build.sh`, `pytest`, `./vendor/bin/phpunit`) and run `:make`.  
- Step through compiler or test failures using the same quickfix reflex (`]q` and `[q`).  

### Native Navigation

- Walk cross-file jump history with `<C-o>` (back) and `<C-i>` (forward) after `grd` (definition), `grr` (references), or `[[` (function start).  
- Drop uppercase global marks with `mA` and snap back from anywhere in the project with `'A`.  
- Open the parent directory as an editable buffer with `-` (`oil.nvim`) to rename, create, or delete files using normal Vim edits and `:w`.  

### Direct CLI Git and Native Debuggers

- Run Git directly in a shell or tmux pane (`git status -sb`, `git add -p`, `git diff --staged`, `git log --oneline --graph -n 20`) and use `gitsigns` (`]c`, `[c`, `<leader>hp`, `<leader>hs`) for quick in-buffer hunks.  
- Use `gdb` or `lldb` directly for C and Rust (`b file:line`, `r`, `n`, `s`, `bt`, `p expr`, `x/16bx addr`), and keep `nvim-dap` (`<F5>`, `<leader>b`) for protocol-attached debugging like PHP Xdebug.  

## Maintenance

- Run `:Lazy clean` after removing plugin specs to delete unused checkouts from `~/.local/share/nvim/lazy` and update `lazy-lock.json`.  
- Measure startup changes with `nvim --headless --startuptime /tmp/nvim.log +qa`.  
