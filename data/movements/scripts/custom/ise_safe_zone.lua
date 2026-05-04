local SAFE_TILE_ID = 29078
local SAFE_TILE_STORAGE = 679203 -- any free storage

function onStepIn(cid, item, position, lastPosition)
    if isPlayer(cid) and item.itemid == SAFE_TILE_ID then
        setPlayerStorageValue(cid, SAFE_TILE_STORAGE, 1)
    end
    return true
end

function onStepOut(cid, item, position, lastPosition)
    if isPlayer(cid) and item.itemid == SAFE_TILE_ID then
        setPlayerStorageValue(cid, SAFE_TILE_STORAGE, -1)
    end
    return true
end