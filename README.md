# peaNvim

Neovim config using native `vim.pack` - LSP, completion, formatting, and a focused plugin set.

## Requirements

- **Neovim nightly** + `git`
- **`ripgrep`** - fzf-lua grep backend
- **`cargo`** - building `blink.cmp` / `blink.pairs`
- **`lazygit`** - git UI in terminal tab
- **`$AI_EDITOR`** - AI CLI command for `<leader>ai` / `<leader>ac` (e.g. `opencode`)

## Quick start

```sh
git clone https://github.com/cpea2506/nvim.git ~/.config/nvim
```

Start Neovim - plugins bootstrap on first launch. Run `:Mason` to install LSP servers.

## What's inside

Plugin definitions live in [`plugin/`](plugin).

| Area            | Plugins                                                                            |
| --------------- | ---------------------------------------------------------------------------------- |
| Package manager | `vim.pack`                                                                         |
| UI              | `one_monokai`, `lualine`, `nvim-web-devicons`, `nvim-navic`                        |
| Navigation      | `fyler`, `fzf-lua`                                                                 |
| Git             | `gitsigns`                                                                         |
| Terminal        | `toggleterm`                                                                       |
| Syntax          | `nvim-treesitter`, `nvim-treesitter-context`                                       |
| LSP             | `mason.nvim`, `nvim-lspconfig`, `roslyn.nvim`                                      |
| Completion      | `blink.cmp`, `blink.pairs`, `friendly-snippets`                                    |
| Editing         | `relative-toggle`, `select.nvim`, `input.nvim`, `nvim-surround`, `numb`, `quicker` |
| Formatting      | `conform.nvim`                                                                     |
| Debug           | `debugmaster.nvim`, `nvim-dap`, `nvim-dap-unity`                                   |

## Keymaps

Leader: `<Space>` ([`lua/pea/options.lua`](lua/pea/options.lua)).

<details>
<summary><b>Window & buffer</b></summary>

| Key           | Mode | Action                      |
| ------------- | ---- | --------------------------- |
| `<C-h/j/k/l>` | n    | Navigate windows            |
| `<C-h/j/k/l>` | i    | Move cursor in insert       |
| `<C-s>`       | n    | Save                        |
| `<leader>w`   | n    | Save (no autocmds)          |
| `<C-e>`       | n    | Close buffer                |
| `< / >`       | v    | Indent left/right, reselect |
| `<leader>q`   | n    | Quit                        |

</details>

<details>
<summary><b>LSP</b> (buffer-local on attach)</summary>

[`lua/pea/lsp/methods.lua`](lua/pea/lsp/methods.lua)

| Key  | Mode | Action                           |
| ---- | ---- | -------------------------------- |
| `gd` | n    | Definition                       |
| `gD` | n    | Type definition                  |
| `gr` | n    | References                       |
| `gi` | n    | Implementation                   |
| `gl` | n    | Line diagnostics                 |
| `gw` | n    | Workspace diagnostics → quickfix |
| `gn` | n    | Rename                           |
| `ga` | n/v  | Code action                      |

</details>

<details>
<summary><b>Search & files</b></summary>

[`plugin/picker.lua`](plugin/picker.lua), [`plugin/explorer.lua`](plugin/explorer.lua)

| Key          | Mode | Action                |
| ------------ | ---- | --------------------- |
| `<leader>e`  | n    | File explorer (Fyler) |
| `<leader>sf` | n    | File search           |
| `<leader>st` | n    | Live grep             |
| `<leader>sb` | n    | Buffers               |

</details>

<details>
<summary><b>Terminal</b></summary>

[`plugin/terminal.lua`](plugin/terminal.lua) - uses `toggleterm`.

| Key          | Mode | Action                                       |
| ------------ | ---- | -------------------------------------------- |
| `<C-t>`      | n/t  | Toggle terminal (horizontal, height 15)      |
| `<C-\>`      | t    | Exit terminal mode                           |
| `<leader>gg` | n    | Lazygit (tab)                                |
| `<leader>ai` | n    | `$AI_EDITOR` (vertical, width 80)            |
| `<leader>ac` | n    | `$AI_EDITOR --continue` (vertical, width 80) |

</details>

<details>
<summary><b>Completion</b></summary>

[`plugin/cmp.lua`](plugin/cmp.lua) - blink.cmp `super-tab` preset, plus `<CR>` to accept.

| Key               | Mode | Action                   |
| ----------------- | ---- | ------------------------ |
| `<C-p>` / `<C-n>` | i    | Navigate                 |
| `<C-b>` / `<C-f>` | i    | Scroll docs              |
| `<CR>` / `<Tab>`  | i    | Accept / snippet forward |
| `<S-Tab>`         | i    | Snippet backward         |
| `<C-space>`       | i    | Show menu                |
| `<C-e>`           | i    | Hide menu                |

</details>

<details>
<summary><b>Tools</b></summary>

| Key          | Mode | Action                           |
| ------------ | ---- | -------------------------------- |
| `<leader>f`  | n    | Format buffer                    |
| `<leader>ph` | n    | Review package updates (offline) |
| `<leader>ps` | n    | Update packages                  |
| `<leader>d`  | n    | Toggle debug mode                |
| `[c`         | n    | Jump to treesitter context       |

</details>

<details>
<summary><b>Plugin-local</b></summary>

| Key               | Context       | Action                 |
| ----------------- | ------------- | ---------------------- |
| `o`               | Mason         | Toggle package expand  |
| `d`               | Mason         | Uninstall package      |
| `<C-d>` / `<C-u>` | FzfLua picker | Preview page down / up |

</details>

### Autocommands

[`lua/pea/autocmds.lua`](lua/pea/autocmds.lua)

| Behavior           | Detail                                  |
| ------------------ | --------------------------------------- |
| Yank highlight     | `TextYankPost` / `TextPutPost`          |
| Close help buffers | `q` in `help`, `man`, `qf`, `nvim-pack` |
| Restore cursor     | `BufReadPost` → last position, centered |
| Auto `hlsearch`    | On only while searching (`/ ? * # n N`) |

## LSP servers

Server configs: [`after/lsp/`](after/lsp)

| Server       | Language         |
| ------------ | ---------------- |
| `emmylua_ls` | Lua              |
| `roslyn`     | C#               |
| `shaderls`   | ShaderLab / GLSL |

Custom filetypes ([`ftdetect/`](ftdetect)):

| Pattern               | Filetype     | Notes                  |
| --------------------- | ------------ | ---------------------- |
| `*.shader`, `*.cginc` | `glsl`       | Enables `shaderls` LSP |
| `*.jslib`, `*.jpre`   | `javascript` |                        |
| `*.asmdef`            | `json`       |                        |

Install via `:Mason`, override in `after/lsp/<server>.lua`.

## Formatting

**Conform** formats only changed git hunks on save, with LSP fallback ([`plugin/formatter.lua`](plugin/formatter.lua)). `<leader>f` formats the whole buffer.

| Language                                  | Formatter      |
| ----------------------------------------- | -------------- |
| JSON/JSONC, Markdown, JS, TS, Svelte, CSS | `prettier`     |
| C/C++                                     | `clang-format` |
| TOML                                      | `taplo`        |
| Shell                                     | `shfmt`        |
