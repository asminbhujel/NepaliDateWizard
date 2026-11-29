local bs_date_cache = ""

function Update()
    local file = io.open(SKIN:GetVariable("CURRENTPATH") .. "bs.txt", "r")

    if file then
        local content = file:read("*all")
        file:close()
        -- Trim trailing whitespace/newlines
        content = content:match("^%s*(.-)%s*$")
        if content ~= "" then
            bs_date_cache = content
            return content
        end
    end

    return bs_date_cache ~= "" and bs_date_cache or "Loading..."
end
