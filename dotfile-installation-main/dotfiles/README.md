# My Dotfiles
## My Bash Configuration
So, it surprises people to learn that I actually use bash instead of zsh oftentimes. Personally, I think it is just the fact that I am so used to using it, and truth be told; I don't really have a lot of experience using zsh. 

However, I am updating my configuration for zsh as well.

## My Neovim Plugin Manager
I just thought that a plugin manager should have basic error-handling built in. See below. 

## My Complex Neovim Configuration
My Neovim Distro is very complex like most of my life, but it works for me.

### Development Mode
I've taken AstroNvim as my base and tailored it with all of my favorite tools to make this totally awesome workhorse of an IDE. 

(video coming soon)

### Writing Mode
Here, I scoured the internet of all the plugins related to professional writing and I included my favorite ones. Also, I give you choice with some tools where you can simply enable them if you would like to use them. 

### Other Neovim Distros
I have several Neovim Distros that I've used/tried over the years, and there are things that I genuinely like about them. For that reason, I like to keep up on the latest features of all these wonderful distros that I love so much.

### My Neovim Switcher
Basically, how it works is that I have renamed these distros inside a folder called nvim-configs. From here, I use a symlink to point my desired distro to the ~/.config/nvim directory. From here, it reads the config and outputs the distro that I choose.

## My Tmux Configuration
Seriously, I think Tmux is one of my favorite pieces of software when it comes to Linux minimalism. I am redoing my Tmux config presently but I am going to have a very original configuration.

So far, I am working with my own version of The Primeagen's tmuxifier where I use pipe a lot of directories through fzf and it gives me the opportunity to navigate through my system really fast.

I have other shortcuts as well that I will be rolling out very soon.

# My Nifty Plugin Manager
## liteplug.nvim — Minimal Neovim Plugin Manager
A simple, lightweight Lua plugin manager for Neovim with support for:

- Installing plugins from GitHub, GitLab, Bitbucket, Codeberg, SourceHut, or custom git servers  
- Managing enabled and disabled plugins by physically moving them between `start` and `disabled` directories  
- Selectively loading plugin configs from `lua/plugins/` based on `"config": true|false` in your plugin definitions  
- Lockfile support via `plugins.lock.json` to track installed versions  
- Local plugins support (via symlinks)  
- Automatic pruning of unused plugins  
- Flexible plugin version pinning (tags/branches)  
- Simple JSON or Lua table plugin specification  

---

## Installation

Place `liteplug.lua` somewhere in your `runtimepath`, e.g., `~/.config/nvim/lua/liteplug.lua`.

---

## Basic Usage (in `init.lua`)

```lua
local liteplug = require("liteplug")

-- Load plugins from JSON
liteplug.from_json("plugins.json", {
  update = true,         -- update plugins on setup
  prune = true,          -- remove unused plugins
  reload_on_install = true, -- notify if restart is needed
})

-- Or load from Lua table directly:
liteplug.setup({
  { repo = "nvim-treesitter/nvim-treesitter", tag = "v0.9.0", config = true },
  { "tpope/vim-commentary" },
  { repo = "~/projects/my-local-plugin", local = true, config = false }, -- local plugin disabled
})

```

## plugins.json file
- Plugin Specification (plugins.json or Lua Table)
- Plugins can be specified as simple strings or detailed tables.

Example plugins.json:

```json

[
  "tpope/vim-surround",
  {
    "repo": "nvim-treesitter/nvim-treesitter",
    "tag": "v0.9.0",
    "config": true,
    "update": true
  },
  {
    "repo": "folke/tokyonight.nvim",
    "config": true
  },
  {
    "repo": "/home/username/projects/my-local-plugin",
    "local": true,
    "config": false
  },
  {
    "repo": "myuser/custom-repo",
    "git_server": "gitlab",
    "config": true
  }
]

```

This installs from https://gitlab.com/myuser/myrepo.
### Fields:
| Field        | Type    | Description                                                                                        |
| ------------ | ------- | -------------------------------------------------------------------------------------------------- |
| `repo`       | string  | Plugin repo in `user/repo` format, full git URL, or local path                                     |
| `local`      | boolean | If `true`, plugin is linked from a local path                                                      |
| `tag`        | string  | Git tag to checkout after cloning                                                                  |
| `branch`     | string  | Git branch to checkout and track                                                                   |
| `config`     | boolean | Whether to load plugin config from `lua/plugins/{plugin}.lua` (default: `true`)                    |
| `update`     | boolean | Whether to update plugin during setup (default: global option)                                     |
| `git_server` | string  | Git hosting provider (`github`, `gitlab`, `bitbucket`, `codeberg`, `sourcehut`, custom URL/domain) |

## Plugins
### Dependencies
One thing that I don't care about dependencies, so I figure if they are installed, I don't really need to declare that you need dependency A, B, or C. So, any dependency, just make sure they are included in the `plugins.json` file.

### lua/plugin folder
Any config that you have nested in this folder will load provided that it's enabled in the `plugins.json` file.

I'm going to give you an easy plugin to include, and a couple more difficult examples so you can see how it loads.

- An easy example
```lua
return function()
  local save = require("auto-save")
  save.setup({})
end
```

- A more complex example:
```lua
return function()
  local lualine = require("lualine")
  local custom_theme = {
    normal = {
      a = { fg = "#0e1f28", bg = "#1c6790", gui = "bold" },
      b = { fg = "#a9d5f2", bg = "#1f2335" },
      c = { fg = "#1c6790", bg = "#0e1f28" },
    },
    insert = { a = { fg = "#0e1f28", bg = "#b58900", gui = "bold" } },
    visual = { a = { fg = "#0e1f28", bg = "#c84341", gui = "bold" } },
    replace = { a = { fg = "#0e1f28", bg = "#2aa198", gui = "bold" } },
    command = { a = { fg = "#0e1f28", bg = "#1c6790", gui = "bold" } },
    inactive = {
      a = { fg = "#1c6790", bg = "#1f2335" },
      b = { fg = "#a9d5f2", bg = "#1f2335" },
      c = { fg = "#839496", bg = "#0e1f28" },
    },
  }
  
  lualine.setup({
      options = {
        icons_enabled = true,
        theme = custom_theme,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        disabled_filetypes = {
          statusline = {},
          winbar = {},
        },
        ignore_focus = {},
        always_divide_middle = true,
        always_show_tabline = true,
        globalstatus = false,
        refresh = {
          statusline = 100,
          tabline = 100,
          winbar = 100,
        },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = {
          { "branch", icon = "" },
          { "diff", icons = { added = " ", modified = "󰬔 ", removed = "" } },
          { "diagnostics", icons = { error = " ", warn = " ", info = " ", hint = " " } },
        },
        lualine_c = { { "filename", icon = " " } },
        lualine_x = { { "encoding", icon = "󰱉 " }, "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { { "filename", icon = "" } },
        lualine_x = { { "location", icon = "" } },
        lualine_y = {},
        lualine_z = {},
      },
      tabline = {},
      winbar = {},
      inactive_winbar = {},
      extensions = {},
    })
end

```

- or maybe another one
```lua
return function()
  -- Load LuaSnip and its vscode snippet loader
  local luasnip = require("luasnip")
  require("luasnip.loaders.from_vscode").lazy_load()

  local cmp = require("cmp")
  cmp.setup({
    snippet = {
      expand = function(args)
        luasnip.lsp_expand(args.body)
      end,
    },
    mapping = cmp.mapping.preset.insert({
      ["<C-Space>"] = cmp.mapping.complete(),
      ["<CR>"] = cmp.mapping.confirm({ select = true }),
      ["<Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        else
          fallback()
        end
      end, { "i", "s" }),

      ["<S-Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        elseif luasnip.jumpable(-1) then
          luasnip.jump(-1)
        else
          fallback()
        end
      end, { "i", "s" }),
    }),
    sources = cmp.config.sources({
      { name = "nvim_lsp" },
      { name = "luasnip" },
      { name = "buffer" },
      { name = "path" },
      { name = "nvim_lua" },
    }),
  })
end
```

You should be able to figure this out fairly easily with these examples.

## Enabled vs Disabled Plugins
- Plugins with "config": false are considered disabled.
- Disabled plugins are installed/moved to .../site/pack/plugins/disabled directory, so Neovim doesn't load them automatically.
- Enabled plugins reside in .../site/pack/plugins/start and are automatically loaded (via packadd).
- When toggling a plugin's config value, liteplug will move the plugin folder between these two directories accordingly.
- Disabled plugins do not load their config files from lua/plugins/.

## Plugin Config Loading
- Your plugin config files should live inside lua/plugins/ directory, named after the plugin (e.g., lua/plugins/nvim-treesitter.lua).
- liteplug loads configs only for enabled plugins (those with "config": true).
- The loader tries multiple matching strategies for config files (exact name, contains, base name, etc.).
- Config modules can return a function or a table with a .setup() method; either will be called.

## Lockfile (plugins.lock.json)
- After installation or update, a lockfile is written recording plugin repos, tags, branches, and status.
- This can be used for reproducible setups or diagnostics.

## Advanced Features
- Supports installing from multiple git hosts, including custom servers.
- Handles local plugins by symlinking directories.
- Prunes unused plugins from both enabled and disabled directories if not present in plugin specs.
- Moves plugins between enabled and disabled folders on config flag change.


## Troubleshooting
If a plugin isn’t loading, verify "config": true is set in your plugin spec.

To disable a plugin without uninstalling, set "config": false; it will be moved to the disabled folder and not loaded.

If you add or remove plugins, use prune = true option to clean up old plugins.

If you use local plugins, ensure paths are correct and accessible.

