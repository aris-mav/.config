local function shq(s)
    return "'" .. s:gsub("'", "'\\''") .. "'"
end

vis:command_register("Open", function(argv, _, _, _, _)
    for _, path in ipairs(argv) do
        if os.getenv("TMUX") then
            vis:communicate(
                "tmux-open",
                "tmux new-window 'vis \"" .. shq(path) .. "\"'"
            )
        elseif os.getenv("KITTY_WINDOW_ID") then
            vis:communicate("kitty-open", "kitty +open '" .. shq(path) .. "'")
        else
            vis:command("open " .. shq(path))
        end
    end

    return true
end, "Open file in external window.")
