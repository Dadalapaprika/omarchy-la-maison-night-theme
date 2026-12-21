-- La Maison Night for Neovim: Omarchy's aether colour scheme with this
-- theme's palette, and syntax in a few inks instead of a rainbow:
-- #f6a33a lamp orange for keywords, #8fbaff for functions, #d09b4d for strings,
-- #f0566a stamp red for constants, #8796cc for comments, and type names in bold ink.
-- Omarchy only loads this from a theme folder you made or linked yourself:
-- `omarchy theme install` leaves out .lua files and uses the generated scheme.
return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        background = "#1b1b1f",
        dark_bg = "#151518",
        darker_bg = "#0f0f12",
        lighter_bg = "#2a324b",
        foreground = "#e9e2d4",
        dark_fg = "#d09b4d",
        light_fg = "#f5f0e6",
        bright_fg = "#fbf8f2",
        muted = "#8796cc",
        red = "#f0566a",
        yellow = "#eeb41b",
        orange = "#f87e37",
        green = "#35c06b",
        cyan = "#4fc1c1",
        blue = "#6ba3f5",
        magenta = "#b877d9",
        brown = "#b39766",
        bright_red = "#ff7b8c",
        bright_yellow = "#fade2a",
        bright_green = "#8fd684",
        bright_cyan = "#7fd6d6",
        bright_blue = "#8fbaff",
        bright_magenta = "#bf8afe",
        accent = "#f6a33a",
        selection = "#2a324b",
        bg = "#1b1b1f",
        fg = "#e9e2d4",
        cursor = "#e9e2d4",
        selection_foreground = "#e9e2d4",
        selection_background = "#2a324b",
      },
      on_highlights = function(hl)
        local R = {
          ink = "#e9e2d4",
          faded = "#8c8883",
          keyword = "#f6a33a",
          call = "#8fbaff",
          string = "#d09b4d",
          constant = "#f0566a",
          comment = "#8796cc",
        }
        local function set(groups, spec)
          for _, group in ipairs(groups) do
            hl[group] = spec
          end
        end
        set({ "Keyword", "Conditional", "Repeat", "Statement", "Exception", "Include", "PreProc", "Define", "Macro", "StorageClass", "@keyword", "@keyword.function", "@keyword.return", "@keyword.conditional", "@keyword.repeat", "@keyword.import", "@keyword.exception", "@keyword.operator", "@keyword.modifier", "@keyword.type", "@keyword.coroutine", "@tag", "@tag.builtin", "@lsp.type.keyword" }, { fg = R.keyword })
        set({ "Function", "@function", "@function.call", "@function.method", "@function.method.call", "@function.builtin", "@function.macro", "@constructor", "@tag.attribute", "@lsp.type.function", "@lsp.type.method", "@lsp.type.macro", "@lsp.type.decorator" }, { fg = R.call })
        set({ "String", "Character", "@string", "@string.special", "@string.documentation", "@character", "@lsp.type.string" }, { fg = R.string })
        set({ "Number", "Float", "Boolean", "Constant", "Special", "SpecialChar", "@number", "@number.float", "@boolean", "@constant", "@constant.builtin", "@constant.macro", "@string.escape", "@string.regexp", "@character.special", "@lsp.type.enumMember", "@lsp.type.number", "@lsp.type.regexp" }, { fg = R.constant })
        set({ "Type", "Structure", "Typedef", "@type", "@type.builtin", "@type.definition", "@module", "@module.builtin", "@lsp.type.class", "@lsp.type.type", "@lsp.type.interface", "@lsp.type.enum", "@lsp.type.struct", "@lsp.type.namespace", "@markup.heading", "@markup.strong" }, { fg = R.ink, bold = true })
        set({ "Comment", "@comment", "@comment.documentation", "@lsp.type.comment", "@markup.quote" }, { fg = R.comment, italic = true })
        set({ "Operator", "Delimiter", "@operator", "@punctuation", "@punctuation.delimiter", "@punctuation.bracket", "@punctuation.special", "@tag.delimiter", "@markup.list", "@lsp.type.operator" }, { fg = R.faded })
        set({ "Identifier", "@variable", "@variable.member", "@property", "@field", "@lsp.type.variable", "@lsp.type.property" }, { fg = R.ink })
        set({ "@variable.parameter", "@parameter", "@lsp.type.parameter", "@lsp.type.typeParameter", "@markup.italic" }, { fg = R.ink, italic = true })
        set({ "@variable.builtin", "@lsp.typemod.variable.defaultLibrary" }, { fg = R.keyword, italic = true })
        set({ "@markup.link", "@markup.link.url" }, { fg = R.call, underline = true })
        set({ "@markup.raw", "@markup.raw.block" }, { fg = R.string })
        set({ "@constructor.lua" }, { fg = R.faded })
      end,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
