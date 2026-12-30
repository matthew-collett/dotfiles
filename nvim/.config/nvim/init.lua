require("vim._core.ui2").enable({
  msg = {
    targets = {
      default = "msg",
      list_cmd = "pager",
      shell_out = "pager",
      shell_err = "pager",
    },
  },
})

require("core")
require("plugins")
