-- stylua: ignore
-- if true then return {} end

--- doesnt work yet
---@type LazySpec
return {
  "nvim-mini/mini.ai",
  -- @module "mini.ai"
  -- @type config
  opts = {
    custom_textobjects = {
      r = { "%b[asdf]", "^.().*().$" },
    },
  },
}
