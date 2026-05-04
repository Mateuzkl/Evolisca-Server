function onSay(cid, words, param)
    local dollData = getStorage("prevDoll")

    if not dollData or dollData == "-1" then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "No doll has been spawned yet.")
        return true
    end

    local t = table.unserialize(dollData)
    if not t or type(t) ~= "table" or #t < 4 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Stored doll data is invalid.")
        return true
    end

    local itemid = t[1]
    local pos = {x = t[2], y = t[3], z = t[4]}
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, string.format(
        "Last Doll Spawn:\nItem ID: %d\nPosition: X: %d, Y: %d, Z: %d", itemid, pos.x, pos.y, pos.z))

    return true
end
