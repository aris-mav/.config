require("vis")

vis.events.subscribe(vis.events.INIT, function()
    require("keybinds")
end)

require("options")

require("plugins.open")
require("plugins.slime")
require("plugins.fmt")
require("plugins.gotofile")
