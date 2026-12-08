-- Extended motions/operators
-- Comments are built into Neovim: gcc toggles a line, gc{motion} / visual gc
-- toggles a range, gcgc uncomments the adjacent commented block
return {
  { 'andymass/vim-matchup' },     -- Even better %
  { 'tpope/vim-repeat' },         -- Repeating supported plugin maps
  { 'godlygeek/tabular' },        -- Text filtering and alignment
  { 'machakann/vim-sandwich' },   -- Search/select/edit sandwiched textobjects
  { 'arthurxavierx/vim-caser' },  -- Easily change word casing

  -- Treesitter-aware commentstring for gc, e.g. {/* */} for JSX
  { 'folke/ts-comments.nvim', event = 'VeryLazy', opts = {} },
  {
    "hat0uma/csvview.nvim",
    ---@module "csvview"
    ---@type CsvView.Options
    opts = {
      parser = { comments = { "#", "//" } },
      keymaps = {
        -- Text objects for selecting fields
        textobject_field_inner = { "if", mode = { "o", "x" } },
        textobject_field_outer = { "af", mode = { "o", "x" } },
        -- Excel-like navigation:
        -- Use <Tab> and <S-Tab> to move horizontally between fields.
        -- Use <Enter> and <S-Enter> to move vertically between rows and place the cursor at the end of the field.
        -- Note: In terminals, you may need to enable CSI-u mode to use <S-Tab> and <S-Enter>.
        jump_next_field_end = { "<Tab>", mode = { "n", "v" } },
        jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } },
        jump_next_row = { "<Enter>", mode = { "n", "v" } },
        jump_prev_row = { "<S-Enter>", mode = { "n", "v" } },
      },
    },
    cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
  },
}
