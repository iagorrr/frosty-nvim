-- TODO: Lazy load gitsigns

local default_opts = {
    signs = {},
    signs_staged = {},
    -- Needed to unstage hunks; staged changes are shown with dimmed signs
    signs_staged_enable = true,
    current_line_blame_formatter = "  <author>, <author_time:%Y-%m-%d> • <summary>",
}

for name, sign in pairs(require("icons").git_gutter) do
    default_opts.signs[name] = { text = sign }
    default_opts.signs_staged[name] = { text = sign }
end

--- Unstage the hunk under the cursor, or the lines in `range`.
--- gitsigns' `stage_hunk` unstages only when the lines have no unstaged changes
--- (otherwise it stages them), so refuse in that case to never stage by accident.
---@param range? [integer, integer]
local function unstage_hunk(range)
    local gitsigns = require "gitsigns"
    local cursor = vim.fn.line "."
    local first, last = range and range[1] or cursor, range and range[2] or cursor

    for _, hunk in ipairs(gitsigns.get_hunks() or {}) do
        local start = math.max(hunk.added.start, 1)
        local finish = start + math.max(hunk.added.count, 1) - 1

        if first <= finish and last >= start then
            vim.notify(
                "These lines have unstaged changes, stage or discard them first",
                vim.log.levels.WARN,
                { title = "Gitsigns" }
            )
            return
        end
    end

    gitsigns.stage_hunk(range)
end

-- Config function defined in `plugins/snacks/init.lua`
return {
    "lewis6991/gitsigns.nvim",

    lazy = false,
    keys = {
        { "<leader>gs", "<cmd>Gitsigns stage_hunk<cr>", mode = { "n" }, desc = "Stage hunk" },
        { "<leader>gs", ":Gitsigns stage_hunk<cr>", mode = "v", desc = "Stage selected hunk lines" },
        { "<leader>gS", unstage_hunk, mode = "n", desc = "Unstage hunk" },
        {
            "<leader>gS",
            function()
                local first, last = vim.fn.line "v", vim.fn.line "."
                unstage_hunk { math.min(first, last), math.max(first, last) }
                vim.api.nvim_feedkeys(vim.keycode "<esc>", "n", false)
            end,
            mode = "v",
            desc = "Unstage selected hunk lines",
        },
        { "<leader>gx", "<cmd>Gitsigns reset_hunk<cr>", desc = "Discard hunk" },
        { "<leader>gp", "<cmd>Gitsigns preview_hunk_inline<cr>", desc = "Preview hunk" },

        { "<leader>gb", "<cmd>Gitsigns blame_line<cr>", desc = "Blame line" },
        { "<leader>gB", "<cmd>Gitsigns blame<cr>", desc = "Blame file" },

        { "]g", "<cmd>Gitsigns next_hunk<cr><cr>", desc = "Next git hunk" },
        { "[g", "<cmd>Gitsigns prev_hunk<cr><cr>", desc = "Previous git hunk" },

        { "ig", "<cmd>Gitsigns select_hunk<cr>", mode = { "o", "x" }, desc = "git hunk" },
        { "ag", "<cmd>Gitsigns select_hunk<cr>", mode = { "o", "x" }, desc = "git hunk" },
    },

    opts = default_opts,

    specs = {
        {
            "catppuccin/nvim",
            optional = true,
            opts = {
                integrations = {
                    gitsigns = true,
                },
            },
        },

        {
            "lewis6991/satellite.nvim",
            optional = true,
            opts_extend = { "excluded_filetypes" },
            opts = {
                excluded_filetypes = {
                    "gitsigns-blame",
                },
            },
        },
    },
}
