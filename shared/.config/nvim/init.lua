-- Load order matters: leaders and options first, then plugins, then keymaps.
require("config.opts")
require("config.lazy")
require("config.keys")
require("config.cmds")
