local wingsTable = {
  [1] = {name = "Ember Wings", id = "1421", mountcd  = "1", price = 1},
  [2] = {name = "Space Wings", id = "1647", mountcd  = "2", price = 1},
  [3] = {name = "Demonic Skull Wings", id = "1462", mountcd  = "3", price = 1},
  [4] = {name = "Spotted Wings", id = "1571", mountcd  = "4", price = 1},
  [5] = {name = "Fires Embrace Wings", id = "1448", mountcd  = "5", price = 1},
  [6] = {name = "Smokey Clouds Wings", id = "1449", mountcd  = "6", price = 1},
  [7] = {name = "Skeletal Wings", id = "1570", mountcd  = "7", price = 1},
  [8] = {name = "Archangel Wings", id = "1579", mountcd  = "8", price = 1},
  [9] = {name = "Shadow Hands Wings", id = "1454", mountcd  = "9", price = 1},
  [10] = {name = "Boned Dragon Wings", id = "1563", mountcd  = "10", price = 1},
  [11] = {name = "Feathered Wings", id = "1562", mountcd  = "11", price = 1},
  [12] = {name = "Charged Wings", id = "1555", mountcd  = "12", price = 1},
  [13] = {name = "Feather Tipped Fairy Wings", id = "1566", mountcd  = "13", price = 1},
  [14] = {name = "Blood Horns Wings", id = "1474", mountcd  = "14", price = 1},
  [15] = {name = "Enchanted Twig Wings", id = "1472", mountcd  = "15", price = 1},
  [16] = {name = "Hellcore Wings", id = "1511", mountcd  = "16", price = 1},
  [17] = {name = "Ancient Wings", id = "1525", mountcd  = "17", price = 1},
  [18] = {name = "Magma Wings", id = "1500", mountcd  = "18", price = 1},
  [19] = {name = "Butterfly Wings", id = "1512", mountcd  = "19", price = 1},
  [20] = {name = "Golden Wings", id = "1540", mountcd  = "26", price = 1}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not (getHoldingPlayer(item.uid) == cid) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before using the item, you must first carry it in your backpack.")
    end

    local playerWingsTable = {}
    for k, data in ipairs(wingsTable) do
        if not canPlayerWearWing(cid, data.mountcd) then
            table.insert(playerWingsTable, data)
        end
    end

    if #playerWingsTable > 0 then
    doSendPlayerExtendedOpcode(cid,110, json.encode({action = "OpenWingsWindow", data = playerWingsTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all wings was available in this window\nbe sure if we add new wings in this window will open for you.")
end
    
    return true
end

