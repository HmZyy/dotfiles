return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#120D1D", -- Default background
                base01 = "#7f719e", -- Lighter background (status bars)
                base02 = "#120D1D", -- Selection background
                base03 = "#7f719e", -- Comments, invisibles
                base04 = "#EBD1EC", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#EBD1EC", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#b0789f", -- Variables, errors, red
                base09 = "#d3b0c9", -- Integers, constants, orange
                base0A = "#BE98B4", -- Classes, types, yellow
                base0B = "#6B8BB0", -- Strings, green
                base0C = "#a3afd1", -- Support, regex, cyan
                base0D = "#9F9CE3", -- Functions, keywords, blue
                base0E = "#c79bca", -- Keywords, storage, magenta
                base0F = "#e2cfdd", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
