local auraTable = {
  [1] = {name = "Blood Circle", id = "1422", mountcd  = "1", price = 1},
  [2] = {name = "Shadow Minions", id = "1423", mountcd  = "2", price = 1},
  [3] = {name = "Rising Blood Skulls", id = "1433", mountcd  = "3", price = 1},
  [4] = {name = "Blood Pool", id = "1440", mountcd  = "4", price = 1},
  [5] = {name = "Fierce Aura", id = "1479", mountcd  = "5", price = 1},
  [6] = {name = "Water Droplets", id = "1572", mountcd  = "6", price = 1},
  [7] = {name = "Death Ring", id = "1578", mountcd  = "7", price = 1},
  [8] = {name = "Energy Aura", id = "1591", mountcd  = "8", price = 1},
  [9] = {name = "Evil Aura", id = "1568", mountcd  = "9", price = 1},
  [10] = {name = "Angel's Crown Aura", id = "1574", mountcd  = "10", price = 1},
  [11] = {name = "Fierce Stars Aura", id = "1486", mountcd  = "11", price = 1},
  [12] = {name = "Fire Circle", id = "1487", mountcd  = "12", price = 1},
  [13] = {name = "Orbs Circle", id = "1533", mountcd  = "13", price = 1},
  [14] = {name = "Spiritual Energy", id = "1538", mountcd  = "14", price = 1},
  [15] = {name = "Blue Aurora", id = "1529", mountcd  = "15", price = 1},
  [16] = {name = "Blue Orbs", id = "1580", mountcd  = "16", price = 1},
  [17] = {name = "Obliterating Aura", id = "1623", mountcd  = "17", price = 1},
  [18] = {name = "Fire Bender", id = "1425", mountcd  = "18", price = 1},
  [19] = {name = "Sacred Aura", id = "1483", mountcd  = "19", price = 1},
  [20] = {name = "Soulfire Aura", id = "1484", mountcd  = "20", price = 1},
  [21] = {name = "Courage Aura", id = "1485", mountcd  = "21", price = 1},
  [22] = {name = "White Flash", id = "1435", mountcd  = "22", price = 1},
  [23] = {name = "Hydrogen", id = "1438", mountcd  = "23", price = 1},
  [24] = {name = "Shine Effect", id = "1437", mountcd  = "24", price = 1},
  [25] = {name = "Pollution Aura", id = "1429", mountcd  = "25", price = 1}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not (getHoldingPlayer(item.uid) == cid) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before using the item, you must first carry it in your backpack.")
    end
    local playerauraTable = {}
    for k, data in ipairs(auraTable) do
        if not canPlayerWearAura(cid, data.mountcd) then
            table.insert(playerauraTable, data)
        end
    end

    if #playerauraTable > 0 then
    doSendPlayerExtendedOpcode(cid,110, json.encode({action = "OpenAuraWindow", data = playerauraTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all aura was available in this window\nbe sure if we add new aura in this window will open for you.")
end
    
    return true
end
