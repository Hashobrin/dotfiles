-- Project-specific additions for working on ~/repo/meishi
-- (FastAPI/SQLAlchemy/Alembic/MySQL backend, htmx + Jinja2 + Bootstrap
-- frontend, pytest/vitest tests, Docker, Mermaid design docs)
return {
  -- neotest-vitest: run the frontend/ vitest suite from neotest (pytest
  -- support for the backend already comes from the lang.python extra)
  {
    "nvim-neotest/neotest",
    optional = true,
    dependencies = { "marilari88/neotest-vitest" },
    opts = function(_, opts)
      opts.adapters = opts.adapters or {}
      opts.adapters["neotest-vitest"] = {}
      -- neotest-python's venv auto-detection globs "*/pyvenv.cfg" and
      -- breaks (ENOENT) when it matches more than one hit — this repo
      -- has both .venv and .dockervenv at the root, so point it at the
      -- real venv explicitly instead of letting it guess.
      opts.adapters["neotest-python"] = {
        python = function(root)
          return { root .. "/.venv/bin/python" }
        end,
      }
    end,
  },

  -- vim-dadbod(-ui): browse/query the MySQL database straight from nvim
  {
    "tpope/vim-dadbod",
    dependencies = {
      "kristijanhusak/vim-dadbod-ui",
      "kristijanhusak/vim-dadbod-completion",
    },
    cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
    keys = {
      { "<leader>D", "<cmd>DBUIToggle<cr>", desc = "Toggle DBUI" },
    },
    init = function()
      vim.g.db_ui_use_nerd_fonts = 1
    end,
  },

  -- emmet-vim: fast HTML markup for the htmx + Jinja2 + Bootstrap templates
  {
    "mattn/emmet-vim",
    ft = { "html", "htmldjango" },
    init = function()
      vim.g.user_emmet_leader_key = "<C-e>"
    end,
  },

  -- treesitter/mason extras used by this project
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "sql", "htmldjango" } },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "flake8" } },
  },
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.python = opts.linters_by_ft.python or {}
      table.insert(opts.linters_by_ft.python, "flake8")
    end,
  },
}
