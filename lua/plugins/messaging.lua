-- Messaging: WhatsApp through whatsapp.nvim, an unofficial client built on whatsmeow (may
-- violate WhatsApp's terms of service). Its store under stdpath("data")/whatsapp holds the
-- linked-device session keys, messages and media unencrypted.
return {
  {
    "dwmkerr/whatsapp.nvim",
    -- Pinned on purpose: keep in sync with `rev` in the flakes repo's
    -- cells/programs/whatsapp.nix, which builds the matching bridge (`wa-bridge` on PATH).
    -- The Lua UI and the bridge speak one protocol, so bump both together.
    commit = "741a9e377140cd7c72b9d61a67ad85a4867c930c",
    cmd = "WhatsApp",
    keys = {
      { "<leader>W", "<cmd>WhatsApp<CR>", desc = "WhatsApp" },
    },
    config = function(plugin)
      -- The plugin keeps its runtime files in dist/, which lazy.nvim does not add itself.
      local dist = plugin.dir .. "/dist"
      vim.opt.rtp:append(dist)
      vim.cmd.source(dist .. "/plugin/whatsapp.lua")

      local bin = vim.fn.exepath("wa-bridge")
      if bin == "" then
        vim.notify("whatsapp.nvim: wa-bridge not on PATH (built by the flakes repo)", vim.log.levels.WARN)
      end
      require("whatsapp").setup({
        bin = bin ~= "" and bin or nil,
        mark_read_on_view = false,
      })
    end,
  },
}
