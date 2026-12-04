local opts = {
    "showeof off",
    "autoindent on",
    "relativenumbers",
    "ignorecase",
    "tabwidth 4",
    "expandtab",
    "shell fish",
}

local ftopts = {
    makefile = { "tabwidth 8", "expandtab off" },
    diff     = { "expandtab off" },
    markdown = { "tabwidth 2" },
    python   = { "colorcolumn 89" },
    text     = { "expandtab off" },
    tsv      = { "expandtab off" },
}

vis.events.subscribe(vis.events.WIN_OPEN, function(win)
    local ext = (win.file.name or ""):match("%.(%w+)$")

    for _, o in ipairs(opts) do
        vis:command("set " .. o)
    end
    for _, o in ipairs(ftopts[win.syntax] or ftopts[ext] or {}) do
        vis:command("set " .. o)
    end

    vis:command(
        "langmap "
        .. "αβψδεφγηιξκλμνοπρστθωςχυζΑΒΨΔΕΦΓΗΙΞΚΛΜΝΟΠΡΤΘΩΣΧΥΖ "
        .. "abcdefghijklmnoprstuvwxyzABCDEFGHIJKLMNOPRTUVWXYZ "
    )
end)
