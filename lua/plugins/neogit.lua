-- TODO: Configure diffview (modularise?)

local default_opts = {
    integrations = {
        diffview = true,
    },
}

local keys = {
    {
        "<leader>gn",
        "<cmd>Neogit kind=tab<cr>",
        desc = "Toggle Neogit",
    },
}

-- Config function defined in `plugins/neo-tree.lua`
return {
    "NeogitOrg/neogit",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "sindrets/diffview.nvim",
    },

    keys = keys,

    cmd = "Neogit",

    opts = default_opts,

    specs = {
        "catppuccin/nvim",
        optional = true,
        opts = {
            integrations = {
                diffview = true,
                neogit = true,
            },
        },
    },
}
