-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- 改esc为jk
vim.keymap.set("i", "jk", "<Esc>", { desc = "退出插入模式" })


-- 在插入模式下，连按两个分号 ;; 自动跳到行尾并只保留一个分号
-- 这非常适合你手速快时，不想按 Ctrl+e 的习惯
vim.keymap.set("i", ";;", "<End>;")

-- 在普通模式下，按空格 + ; 直接在当前行尾加分号并退回普通模式
vim.keymap.set("n", "<leader>;", "A;<Esc>", { desc = "行尾添加分号" })
-- 黑洞寄存器，x/X 不会存入剪切板
vim.keymap.set({ "n", "v" }, "x", '"_x', { desc = "删除字符（不进寄存器）" })
vim.keymap.set({ "n", "v" }, "X", '"_X', { desc = "向左删除字符（不进寄存器）" })

-- 上下插空行，光标不动
vim.keymap.set("n", "[<Space>", "O<Esc>j")
vim.keymap.set("n", "]<Space>", "o<Esc>k")
