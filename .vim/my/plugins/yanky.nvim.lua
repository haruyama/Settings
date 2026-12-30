-- yanky は起動時にクリップボードを読むため、空だと
-- "clipboard: error: Nothing is copied" が表示される。その読み込み中のメッセージを抑制する。
local yanky = require("yanky")
-- 再度 source しても、置き換え後の関数を保存して無限再帰しないようにする。
yanky._init_history = yanky._init_history or yanky.init_history
yanky.init_history = function()
  vim.cmd([[silent lua require("yanky")._init_history()]])
end

require("yanky").setup({
  ring = {
    history_length = 100,
    storage = "shada",
    sync_with_numbered_registers = true,
    cancel_event = "update",
    ignore_registers = { "_" },
    update_register_on_cycle = false,
    permanent_wrapper = nil,
  },
  system_clipboard = {
    sync_with_ring = true,
  },
})
vim.keymap.set({"n","x"}, "p", "<Plug>(YankyPutAfter)")
vim.keymap.set({"n","x"}, "P", "<Plug>(YankyPutBefore)")
vim.keymap.set({"n","x"}, "gp", "<Plug>(YankyGPutAfter)")
vim.keymap.set({"n","x"}, "gP", "<Plug>(YankyGPutBefore)")

vim.keymap.set("n", "<c-p>", "<Plug>(YankyPreviousEntry)")
vim.keymap.set("n", "<c-n>", "<Plug>(YankyNextEntry)")
