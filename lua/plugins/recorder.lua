return {
  "chrisgrieser/nvim-recorder",
  keys = { "q" },
  config = function ()
    require("recorder").setup({})
    require("recorder").recordingStatus()
  end
}
