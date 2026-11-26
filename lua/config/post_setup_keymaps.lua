local wk = require('which-key')
local utils = require("config.utils")

wk.add{ "<leader>cr", group = "[R]elative", mode = { "n", "v" } }
wk.add{ "<leader>ca", group = "[A]bsolute", mode = { "n", "v" } }
wk.add{ "<leader>cl", group = "[L]ocal", mode = { "n", "v" } }
wk.add{ "<leader>crf", utils.copyFilePathRelative,              desc = "Copy File Path (relative)", mode = { "n", "v" } }
wk.add{ "<leader>crl", utils.copyFilePathAndLineNumberRelative, desc = "Copy File Path and Line Number (relative)", mode = { "n", "v" } }
wk.add{ "<leader>caf", utils.copyFilePathAbsolute,              desc = "Copy File Path (absolute)", mode = { "n", "v" } }
wk.add{ "<leader>cal", utils.copyFilePathAndLineNumberAbsolute, desc = "Copy File Path and Line Number (absolute)", mode = { "n", "v" } }
wk.add{ "<leader>clf", utils.copyFileName,                      desc = "Copy File Name", mode = { "n", "v" } }
wk.add{ "<leader>cll", utils.copyFileNameAndLineNumber,         desc = "Copy File Name and Line Number", mode = { "n", "v" } }
wk.add{ "<leader>cg",  utils.copyFilePathAndLineNumberGit,      desc = "Copy Git File Path and Line Number", mode = { "n", "v" } }

-- Toggle quickfix
local function toggle_qf()
  for _, win in ipairs(vim.fn.getwininfo()) do
    if win.quickfix == 1 then
      vim.cmd("cclose")
      return
    end
  end
  vim.cmd("copen")
end

local function qf_older()
  vim.cmd("colder")
  vim.cmd("copen")
end

local function qf_newer()
  vim.cmd("cnewer")
  vim.cmd("copen")
end

wk.add{"<leader>q", group = "[Q]uickfix/[Q]uit"}
wk.add{"<leader>qq", group = "[Q]uit"}
wk.add{"<leader>qf", toggle_qf, desc = "Toggle quickfix" }
wk.add{"<leader>qp", qf_older, desc = "Previous quickfix list" }
wk.add{"<leader>qn", qf_newer, desc = "Next quickfix list" }
wk.add{"<leader>q<cr>", "<cmd>q<cr>", desc = "Quit current window" }
wk.add{"<leader>qq<cr>", "<cmd>qa<cr>", desc = "Quit all" }
wk.add{"<leader>qa<cr>", "<cmd>qa<cr>", desc = "Quit all" }

wk.add{ "<leader>w", group = "[W]rite..."}
wk.add{ "<leader>w<cr>", "<cmd>w<cr>", desc = "Save file" }
wk.add{ "<leader>wq", group = "[W]rite and quit..." }
wk.add{ "<leader>wq<cr>", "<cmd>wq<cr>", desc = "Save file and quit" }

wk.add{ "<leader>ff", group = "Find [f]unctions" }
