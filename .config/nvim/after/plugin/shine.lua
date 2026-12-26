-- Das Farbschema shine färbt schwebende Fenster im selben Grau wie den
-- Markierbalken (#a8a8a8), dadurch ist z. B. im Dateifinder die ausgewählte Datei
-- nicht zu erkennen
local function fix()
  vim.api.nvim_set_hl(0, "NormalFloat", { link = "Normal" })
  vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#666666", bg = "#ffffff" })
  vim.api.nvim_set_hl(0, "SnacksPickerListCursorLine", { bg = "#ffd75f", bold = true })
  vim.api.nvim_set_hl(0, "SnacksPickerDir", { fg = "#606060" })
end

vim.api.nvim_create_autocmd("ColorScheme", { pattern = "shine", callback = fix })
-- falls shine beim Laden dieser Datei schon aktiv ist
if vim.g.colors_name == "shine" then
  fix()
end
