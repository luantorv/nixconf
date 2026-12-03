-- SPDX-FileCopyrightText: 2026 Luis Reis Viera
-- SPDX-License-Identifier: Apache-2.0

vim.api.nvim_create_autocmd('FileType', {
    callback = function(event)
        -- Nix provides the parsers and queries through the runtime path.
        -- File types without a packaged parser keep their normal highlighting.
        if not pcall(vim.treesitter.start, event.buf) then
            return
        end

        vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})

-- Incremental selection is built into Neovim 0.12. Keep the previous keys for
-- growing and shrinking the selected syntax node.
vim.keymap.set({ 'n', 'x' }, '<CR>', function()
    vim.treesitter.select('parent')
end, { desc = 'Select parent syntax node' })

vim.keymap.set('x', '<S-Tab>', function()
    vim.treesitter.select('child')
end, { desc = 'Select child syntax node' })