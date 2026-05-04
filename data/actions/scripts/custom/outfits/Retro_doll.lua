local outfitTableMale = {
 type = "Outfit",
 outfits = {
  
  [1] = {name = "Retro Warrior", id = "962", storage = 19636},
  [2] = {name = "Retro Summoner", id = "964", storage = 19635},
  [3] = {name = "Retro Noble", id = "966", storage = 19634},
  [4] = {name = "Retro Mage", id = "968", storage = 19632},
  [5] = {name = "Retro Knight", id = "970", storage = 19633},
  [6] = {name = "Retro Hunter", id = "972", storage = 19631},
  [7] = {name = "Retro Citizen", id = "974", storage = 19630}
}
}

local outfitTableFemale = {
 type = "Outfit",
 outfits = {
  
  [1] = {name = "Retro Warrior", id = "963", storage = 19636},
  [2] = {name = "Retro Summoner", id = "965", storage = 19635},
  [3] = {name = "Retro Noble", id = "967", storage = 19634},
  [4] = {name = "Retro Mage", id = "969", storage = 19632},
  [5] = {name = "Retro Knight", id = "971", storage = 19633},
  [6] = {name = "Retro Hunter", id = "973", storage = 19631},
  [7] = {name = "Retro Citizen", id = "975", storage = 19630}
}
}
function onUse(cid, item, fromPosition, itemEx, toPosition)
     if not (getHoldingPlayer(item.uid) == cid) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before using the item, you must first carry it in your backpack.")
    end
    local playerOutfitsTable = {}
    local opcode = 110
    if(getPlayerSex(cid) == 0)then
    for k, data in ipairs(outfitTableFemale.outfits) do
        if getCreatureStorage(cid, data.storage) <= 0 then
            table.insert(playerOutfitsTable, data)
        end
    end
end
if(getPlayerSex(cid) == 1)then
    for k, data in ipairs(outfitTableMale.outfits) do
        if getCreatureStorage(cid, data.storage) <= 0 then
            table.insert(playerOutfitsTable, data)
        end
    end
end
    if #playerOutfitsTable > 0 then
    doSendPlayerExtendedOpcode(cid,opcode, json.encode({action = "OpenOutfitWindow", data = playerOutfitsTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all outfits was available in this window\nbe sure if we add new outfits in this window will open for you.")
end
    
    return true
end

