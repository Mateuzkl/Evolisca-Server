function onStepIn(cid, item, position, fromPosition)
    if isPlayer(cid) then
        sendCatacombWindow(cid)
    end
    return true
end