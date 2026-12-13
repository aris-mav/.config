vis:operator_new("gf", function(file, range, _)
    local name = file:content(range)
    local parent = file.path:gsub("/[^/]*$", "")

    local p = io.popen(
        "find '"
            .. parent
            .. "' -type f -path '*"
            .. name
            .. "*' -not -path '*/.git/*'"
    )
    if p then
        local paths = {}
        for path in p:lines() do
            paths[#paths + 1] = path
        end
        p:close()

        if #paths == 0 or #paths > 4 then
            vis:info(
                #paths
                    .. " files matching '"
                    .. name
                    .. "' in '"
                    .. parent
                    .. "'"
            )
        else
            for _, path in ipairs(paths) do
                vis:command("Open " .. path)
            end
        end
    else
        vis:info("io.popen(find) failed")
    end

    return range.start -- new cursor location
end, "Open files matching selection")
