local outfitTableMale = {
 type = "Outfit",
 outfits = {
  
  [1] = {name = "Rune Master", id = "1384", price = 1},
  [2] = {name = "Conjurer", id = "634", price = 1},
  [3] = {name = "Rascoohan", id = "1371", price = 1},
  [4] = {name = "Ranger", id = "684", price = 1},
  [5] = {name = "Death Herald", id = "667", price = 1},
  [6] = {name = "Dream Warden", id = "577", price = 1},
  [7] = {name = "Dragon Slayer", id = "1288", price = 1},
  [8] = {name = "Lupine Warden", id = "899", price = 1},
  [9] = {name = "Entrepreneur", id = "472", price = 1},
  [10] = {name = "Demon", id = "541", price = 1},
  [11] = {name = "Void Master", id = "1202", price = 1},
  [12] = {name = "Evoker", id = "725", price = 1},
  [13] = {name = "Siege Master", id = "1050", price = 1},
  [14] = {name = "Philosopher", id = "873", price = 1},
  [15] = {name = "Chaos Acolyte", id = "665", price = 1},
  [16] = {name = "Arbalester", id = "1936", price = 1},
  [17] = {name = "Deepling", id = "463", price = 1},
  [18] = {name = "Fencer", id = "1929", price = 1},
  [19] = {name = "Percht Raider", id = "1927", price = 1},
  [20] = {name = "Makeshift Warrior", id = "1923", price = 1},
  [21] = {name = "Formal Dress", id = "1931", price = 1},
  [22] = {name = "Dragon Knight", id = "1938", price = 1},
  [23] = {name = "Ancient Aucar", id = "2144", price = 1}
}
}

local outfitTableFemale = {
 type = "Outfit",
 outfits = {
  
  [1] = {name = "Rune Master", id = "1385", price = 1},
  [2] = {name = "Conjurer", id = "635", price = 1},
  [3] = {name = "Rascoohan", id = "1372", price = 1},
  [4] = {name = "Ranger", id = "683", price = 1},
  [5] = {name = "Death Herald", id = "666", price = 1},
  [6] = {name = "Dream Warden", id = "578", price = 1},
  [7] = {name = "Dragon Slayer", id = "1289", price = 1},
  [8] = {name = "Lupine Warden", id = "900", price = 1},
  [9] = {name = "Entrepreneur", id = "471", price = 1},
  [10] = {name = "Demon", id = "542", price = 1},
  [11] = {name = "Void Master", id = "1203", price = 1},
  [12] = {name = "Evoker", id = "724", price = 1},
  [13] = {name = "Siege Master", id = "1051", price = 1},
  [14] = {name = "Philosopher", id = "874", price = 1},
  [15] = {name = "Chaos Acolyte", id = "664", price = 1},
  [16] = {name = "Arbalester", id = "1935", price = 1},
  [17] = {name = "Deepling", id = "464", price = 1},
  [18] = {name = "Fencer", id = "1928", price = 1},
  [19] = {name = "Percht Raider", id = "1926", price = 1},
  [20] = {name = "Makeshift Warrior", id = "1922", price = 1},
  [21] = {name = "Formal Dress", id = "1930", price = 1},
  [22] = {name = "Dragon Knight", id = "1937", price = 1},
  [23] = {name = "Ancient Aucar", id = "2143", price = 1}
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
        if not canPlayerWearOutfit(cid, data.id, 3) then
            table.insert(playerOutfitsTable, data)
        end
    end
end
if(getPlayerSex(cid) == 1)then
    for k, data in ipairs(outfitTableMale.outfits) do
        if not canPlayerWearOutfit(cid, data.id, 3) then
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

