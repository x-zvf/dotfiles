vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"
vim.opt.undofile = true
vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.scrolloff = 5
vim.opt.spell = true
vim.opt.spelllang = { "en", "de", "hu" }
vim.opt.colorcolumn = { 81, 101, 121 }
vim.opt.mousescroll = "ver:1,hor:1"

vim.opt.tabstop = 8
vim.opt.softtabstop = -1
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.foldcolumn = "1"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
vim.o.fillchars = "eob: ,fold: ,foldopen:,foldsep: ,foldinner: ,foldclose:"

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")
vim.keymap.set("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
vim.keymap.set("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
vim.keymap.set("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
vim.keymap.set("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
vim.keymap.set("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
vim.keymap.set("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

vim.keymap.set("n", "<leader>p", '"+p')
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>p", '"+p')
vim.keymap.set("v", "<leader>y", '"+y')

vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/tpope/vim-sleuth",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/folke/lazydev.nvim",
  "https://github.com/saghen/blink.lib",
  "https://github.com/saghen/blink.cmp",
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/f-person/git-blame.nvim",
  "https://github.com/tpope/vim-fugitive",
  "https://github.com/nvim-tree/nvim-web-devicons", -- req. by lualine
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/SmiteshP/nvim-navic",
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/tpope/vim-surround",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/folke/which-key.nvim",
  "https://github.com/kevinhwang91/nvim-ufo",
  "https://github.com/kevinhwang91/promise-async",
  "https://github.com/chomosuke/typst-preview.nvim",
  "https://github.com/Olical/conjure",
  "https://github.com/morhetz/gruvbox",
  "https://codeberg.org/mfussenegger/nvim-dap",
  "https://github.com/rcarriga/nvim-dap-ui",
  "https://github.com/theHamsta/nvim-dap-virtual-text",
  "https://github.com/nvim-neotest/nvim-nio",
  "https://codeberg.org/mfussenegger/nvim-dap-python",
  "https://github.com/leoluz/nvim-dap-go",
  "https://github.com/folke/trouble.nvim",
})
require("vim._core.ui2").enable({})
require("lazydev").setup({})
require("typst-preview").setup({})

vim.cmd.colorscheme("gruvbox")

vim.g["conjure#mapping#doc_word"] = "<localleader>K"
vim.g["conjure#filetypes"] = "clojure,fennel,lisp"

require("oil").setup({
  columns = {
    "icon",
    "permissions",
    "size",
    "mtime",
  },

  view_options = {
    show_hidden = true,
  },
})

vim.lsp.enable({
  "lua_ls",
  "clangd",
  "gopls",
  "pyright",
  "rust_analyzer",
  "emmet_language_server",
  "tinymist",
  "ltext_plus",
})

local tls = require("telescope.builtin")
vim.keymap.set("n", "<leader>fh", tls.help_tags, { desc = "[F]ind [H]elp" })
vim.keymap.set("n", "<leader>fk", tls.keymaps, { desc = "[F]ind [K]eymaps" })
vim.keymap.set("n", "<leader>fs", tls.search_history, { desc = "[F]ind [S]earch history" })
vim.keymap.set("n", "<leader>ff", tls.find_files, { desc = "[F]ind [F]iles" })
vim.keymap.set("n", "<leader>fw", tls.grep_string, { desc = "[F]ind current [W]ord" })
vim.keymap.set("n", "<leader>fg", tls.live_grep, { desc = "[F]ind by [G]rep" })
vim.keymap.set("n", "<leader>fd", tls.diagnostics, { desc = "[F]ind [D]iagnostics" })
vim.keymap.set("n", "<leader>fr", tls.resume, { desc = "[F]ind [R]esume" })
vim.keymap.set("n", "<leader>f.", tls.oldfiles, { desc = '[F]ind Recent Files ("." for repeat)' })
vim.keymap.set("n", "<leader>fb", tls.buffers, { desc = "[F]ind [B]uffers" })
vim.keymap.set("n", "<leader>/", tls.current_buffer_fuzzy_find, { desc = "[/] Fuzzily search in current buffer" })

vim.keymap.set("n", "<leader>fF", function()
  tls.find_files({ no_ignore = true, hidden = true, respect_gitignore = false })
end, { desc = "[F]ind [F]iles all" })
vim.keymap.set("n", "<leader>fG", function()
  tls.live_grep({ no_ignore = true, hidden = true, respect_gitignore = false })
end, { desc = "[F]ind by [G]rep all" })

local tresitter_highlight = {
  ["templ"] = "temp",
  ["svelte"] = "svelte",
  ["javascriptreact"] = "tsx",
  ["typescriptreact"] = "tsx",
}
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(event)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    local buf = event.data and event.data.bufnr or event.buf

    local ft = vim.bo[buf].filetype
    if not (tresitter_highlight[ft] == nil) then
      vim.treesitter.start(buf, tresitter_highlight[ft])
      vim.bo[buf].syntax = "ON"
    end

    -- map("K", function() return vim.lsp.buf.hover() end, "Hover")
    map("<localleader>gd", tls.lsp_definitions, "[L]sp [G]oto [D]efinition")
    map("<localleader>gD", vim.lsp.buf.declaration, "[L]sp [G]oto [D]eclaration")
    map("<localleader>gr", tls.lsp_references, "[L]sp [G]oto [R]eferences")
    map("<localleader>gI", tls.lsp_implementations, "[L]sp [G]oto [I]mplementation")
    map("<localleader>gy", tls.lsp_type_definitions, "[L]sp [G]oto T[y]pe Definition")
    map("<localleader>gi", tls.lsp_incoming_calls, "[L]sp [G]oto [I]coming calls")
    map("<localleader>go", tls.lsp_incoming_calls, "[L]sp [G]oto [O]utgoing calls")
    map("<localleader>sd", tls.lsp_document_symbols, "[L]sp [S]ymbols [D]ocument")
    map("<localleader>sw", tls.lsp_dynamic_workspace_symbols, "[L]sp [S]ymbols [W]orkspace")
    map("<localleader>r", vim.lsp.buf.rename, "[L]sp [R]ename")
    map("<localleader>c", vim.lsp.buf.code_action, "[L]sp [C]ode action")
    map("<localleader>h", vim.lsp.buf.signature_help, "[L]sp signature [H]elp")

    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client == nil then
      return
    end
    if client:supports_method("textDocument/documentHighlight") then
      local highlight_augroup = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })

      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })

      vim.api.nvim_create_autocmd("LspDetach", {
        group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds({ group = "lsp-highlight", buffer = event2.buf })
        end,
      })
    end

    if client:supports_method("textDocument/inlayHint") then
      map("<leader>li", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
      end, "[L]sp [I]nlay hints toggle")
    end

    if client:supports_method("textDocument/documentSymbol") then
      require("nvim-navic").attach(client, buf)
    end
  end,
})

local cmp = require("blink.cmp")
cmp.setup({
  keymap = { preset = "default" },
  appearance = { nerd_font_variant = "mono" },

  completion = {
    ghost_text = {
      enabled = true,
    },
    documentation = { auto_show = true },
    menu = {
      draw = {
        columns = {
          { "kind_icon" },
          { "label", "label_description", gap = 1 },
          { "kind" },
        },
      },
    },
  },
  sources = {
    default = { "lazydev", "lsp", "path", "snippets", "buffer" },
    providers = {
      lazydev = {
        name = "LazyDev",
        module = "lazydev.integrations.blink",
        score_offset = 100,
      },
    },
  },
  fuzzy = { implementation = "prefer_rust_with_warning" },
})

vim.g.gitblame_enabled = 0

require("nvim-navic").setup({
  click = true,
  highlight = true,
  depth_limit = 10,
  depth_limit_indicator = "...",
  separator = " > ",
  lsp = {
    auto_attach = true,
    preference = nil,
  },
})

local git_blame = require("gitblame")
require("lualine").setup({
  sections = {
    lualine_a = { "mode" },
    lualine_b = {
      {
        "filename",
        file_status = true,
        path = 1,
        shorting_target = 20,
      },
    },
    lualine_c = { "diagnostics", { "navic", color_correction = nil } },
    lualine_x = {
      -- {
      --   git_blame.get_current_blame_text,
      --   cond = git_blame.is_blame_text_available,
      -- },
      "diff",
    },
    lualine_y = { "lsp_status", "filetype" },
    lualine_z = { "progress", "location" },
  },
})

vim.pack.add({})
local conform = require("conform")
conform.setup({
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "isort", "black" },
    javascript = { "prettierd" },
    nix = { "nixfmt" },
    rust = { "rustfmt" },
    go = { "gofmt" },
    c = { "clang-format" },
    cpp = { "clang-format" },
  },
  formatters = {
    clang_format = {
      prepend_args = { "--style=file" },
    },
  },
})

local autoformat = true
vim.keymap.set("n", "<leader>cfe", function()
  autoformat = true
end, { desc = "[C]ode auto [F]ormat [E]nable" })

vim.keymap.set("n", "<leader>cfd", function()
  autoformat = false
end, { desc = "[C]ode auto [F]ormat [D]isable" })

vim.keymap.set("n", "<leader>cfb", function()
  conform.format({ async = true, lsp_fallback = true, timeout_ms = 2500 })
end, { desc = "[C]code auto [F]ormat [B]uffer" })

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function(args)
    if autoformat then
      conform.format({ bufnr = args.buf, lsp_fallback = true, timeout_ms = 2500 })
    end
  end,
})

require("trouble").setup({ use_diagnostic_signs = true })
vim.keymap.set(
  "n",
  "<leader>tda",
  "<cmd>Trouble diagnostics toggle<cr>",
  { desc = "[U]I [T]rouble [D]iagnostics [A]ll" }
)
vim.keymap.set(
  "n",
  "<leader>tdb",
  "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
  { desc = "[U]I [D]iagnostics [B]uffer" }
)
vim.keymap.set("n", "<leader>uts", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "[U]I [T]rouble [S]ymbols" })
vim.keymap.set(
  "n",
  "<leader>tL",
  "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
  { desc = "[T]rouble [L]sp (Definitions / references / ...)" }
)

require("ufo").setup({
  provider_selector = function(bufnr, filetype, buftype)
    return { "treesitter", "indent" }
  end,
  enable_get_fold_virt_text = true,
  fold_virt_text_handler = function(virtText, lnum, endLnum, width, truncate)
    local newVirtText = {}
    local suffix = (" 󰁂 %d "):format(endLnum - lnum)
    local sufWidth = vim.fn.strdisplaywidth(suffix)
    local targetWidth = width - sufWidth
    local curWidth = 0
    for _, chunk in ipairs(virtText) do
      local chunkText = chunk[1]
      local chunkWidth = vim.fn.strdisplaywidth(chunkText)
      if targetWidth > curWidth + chunkWidth then
        table.insert(newVirtText, chunk)
      else
        chunkText = truncate(chunkText, targetWidth - curWidth)
        local hlGroup = chunk[2]
        table.insert(newVirtText, { chunkText, hlGroup })
        chunkWidth = vim.fn.strdisplaywidth(chunkText)
        -- str width returned from truncate() may less than 2nd argument, need padding
        if curWidth + chunkWidth < targetWidth then
          suffix = suffix .. (" "):rep(targetWidth - curWidth - chunkWidth)
        end
        break
      end
      curWidth = curWidth + chunkWidth
    end
    table.insert(newVirtText, { suffix, "MoreMsg" })
    return newVirtText
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

local dap = require("dap")
local dapui = require("dapui")
dapui.setup({})
require("nvim-dap-virtual-text").setup({
  all_references = true,
  clear_on_continue = true,
  display_callback = function(variable, buf, stackframe, node, options)
    local val = variable.value:gsub("%s+", " ")
    if string.len(val) > 20 then
      return " " .. string.sub(val, 1, 17) .. "... "
    end
    return " " .. val
  end,
})
dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end

vim.keymap.set("n", "<localleader>db", dap.toggle_breakpoint, { desc = "[D]ebugger [B]reakpoint toggle" })
vim.keymap.set("n", "<localleader>dc", dap.continue, { desc = "[D]ebugger [C]ontinue" })
vim.keymap.set("n", "<localleader>dr", dap.restart, { desc = "[D]ebugger re[s]tart" })
vim.keymap.set("n", "<localleader>dt", dap.terminate, { desc = "[D]ebugger [T]erminate" })
vim.keymap.set("n", "<localleader>dsc", dap.run_to_cursor, { desc = "[D]ebugger [S]tep (run) to [C]ursor" })
vim.keymap.set("n", "<localleader>dsi", dap.step_into, { desc = "[D]ebugger [S]tep [I]nto <F1>" })
vim.keymap.set("n", "<localleader>dso", dap.step_over, { desc = "[D]ebugger [S]tep [O]ver <F2>" })
vim.keymap.set("n", "<localleader>dsu", dap.step_out, { desc = "[D]ebugger [S]tep [U]p (over) <F3>" })
vim.keymap.set("n", "<localleader>dsb", dap.step_back, { desc = "[D]ebugger [S]tep [B]ackwards <F4>" })

vim.keymap.set("n", "<F1>", dap.step_into, { desc = "Step Into" })
vim.keymap.set("n", "<F2>", dap.step_over, { desc = "Step Over" })
vim.keymap.set("n", "<F3>", dap.step_out, { desc = "Step out" })
vim.keymap.set("n", "<F4>", dap.step_back, { desc = "Step backwards" })

vim.keymap.set({ "n", "v" }, "<leader>de", function()
  dapui.eval(nil, { enter = true })
end, { desc = "[D]ebugger [E]val word/region" })

dap.configurations.c = {
  {
    name = "Launch",
    type = "gdb",
    request = "launch",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    args = {}, -- provide arguments if needed
    cwd = "${workspaceFolder}",
    stopAtBeginningOfMainSubprogram = false,
  },
  {
    name = "Select and attach to process",
    type = "gdb",
    request = "attach",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    pid = function()
      local name = vim.fn.input("Executable name (filter): ")
      return require("dap.utils").pick_process({ filter = name })
    end,
    cwd = "${workspaceFolder}",
  },
  {
    name = "Attach to gdbserver :1234",
    type = "gdb",
    request = "attach",
    target = "localhost:1234",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
  },
}
dap.configurations.cpp = dap.configurations.c

dap.configurations.rust = {
  {
    name = "Launch",
    type = "rust-gdb",
    request = "launch",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    args = {}, -- provide arguments if needed
    cwd = "${workspaceFolder}",
    stopAtBeginningOfMainSubprogram = false,
  },
  {
    name = "Select and attach to process",
    type = "rust-gdb",
    request = "attach",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    pid = function()
      local name = vim.fn.input("Executable name (filter): ")
      return require("dap.utils").pick_process({ filter = name })
    end,
    cwd = "${workspaceFolder}",
  },
  {
    name = "Attach to gdbserver :1234",
    type = "rust-gdb",
    request = "attach",
    target = "localhost:1234",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
  },
}

require("dap-go").setup({
  dap_configurations = {
    {
      type = "go",
      name = "Attach delve air",
      mode = "remote",
      host = "127.0.0.1",
      port = 38697,
      request = "attach",
    },
  },
})
require("dap-python").setup("python3")
