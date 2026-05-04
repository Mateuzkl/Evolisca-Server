local birdsTable = {
  {name = "Spectre", outfitId = 1946, id = 1},
  {name = "Esabon", outfitId = 1947, id = 2},
  {name = "Green Bat", outfitId = 2114, id = 3},
  {name = "Ynremr", outfitId = 2090, id = 4},
  {name = "Bast", outfitId = 2091, id = 5},
  {name = "Lorenna", outfitId = 2092, id = 6},
  {name = "Iatosr", outfitId = 2097, id = 7},
  {name = "Flamebringer", outfitId = 2083, id = 8},
  {name = "Magmortar", outfitId = 2089, id = 9}
  }

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not (getHoldingPlayer(item.uid) == cid) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before using the item, you must first carry it in your backpack.")
    end
    local playerBirdsTable = {}
    for k, data in ipairs(birdsTable) do
        if not canPlayerWearBirds(cid, data.id) then
            table.insert(playerBirdsTable, data)
        end
    end

    if #playerBirdsTable > 0 then
    doSendPlayerExtendedOpcode(cid,110, json.encode({action = "OpenBirdsWindow", data = playerBirdsTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all birds was available in this window\nbe sure if we add new birds in this window will open for you.")
end
    
    return true
end