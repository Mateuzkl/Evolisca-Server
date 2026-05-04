local mountTable = {
    type = "Mount",
    mounts = {
  [1] = {name = "Carpacosaurus", id = "622", mountcd  = "45", price = 1},
  [2] = {name = "Death Crawler", id = "624", mountcd  = "46", price = 1},
  [3] = {name = "Azudocus", id = "621", mountcd  = "44", price = 1},
  [4] = {name = "Flamesteed", id = "626", mountcd  = "47", price = 1},
  [5] = {name = "Jade Lion", id = "627", mountcd  = "48", price = 1},
  [6] = {name = "Jade Pincer", id = "628", mountcd  = "49", price = 1},
  [7] = {name = "Winter King", id = "631", mountcd  = "52", price = 1},
  [8] = {name = "Doombringer", id = "644", mountcd  = "53", price = 1},
  [9] = {name = "Tundra Rambler", id = "672", mountcd  = "62", price = 1},
  [10] = {name = "Magic Carpet", id = "689", mountcd  = "66", price = 1},
  [11] = {name = "Floating Kashmir", id = "690", mountcd  = "67", price = 1},
  [12] = {name = "Sea Devil", id = "734", mountcd  = "78", price = 1},
  [13] = {name = "Highland Yak", id = "673", mountcd  = "63", price = 1},
  [14] = {name = "Sparkion", id = "883", mountcd  = "94", price = 1},
  [15] = {name = "Glacier Vagabond", id = "674", mountcd  = "64", price = 1},
  [16] = {name = "Flying Divan", id = "688", mountcd  = "65", price = 1},
  [17] = {name = "Void Watcher", id = "1389", mountcd  = "179", price = 1},
  [18] = {name = "Rune Watcher", id = "1390", mountcd  = "180", price = 1},
  [19] = {name = "Neon Sparkid", id = "889", mountcd  = "98", price = 1},
  [20] = {name = "Rift Watcher", id = "1391", mountcd  = "181", price = 1},
  [21] = {name = "Ivory Fang", id = "901", mountcd  = "100", price = 1},
  [22] = {name = "Shadow Claw", id = "902", mountcd  = "101", price = 1},
  [23] = {name = "Snow Pelt", id = "903", mountcd  = "102", price = 1},
  [24] = {name = "Haze", id = "1269", mountcd  = "162", price = 1},
  [25] = {name = "Siegebreaker", id = "649", mountcd  = "56", price = 1},
  [26] = {name = "Poisonbane", id = "650", mountcd  = "57", price = 1},
  [27] = {name = "Mutated Abomination", id = "1924", mountcd  = "186", price = 1},
  [28] = {name = "Mystic Raven", id = "1912", mountcd  = "184", price = 1},
  [29] = {name = "Foxmouse", id = "2133", mountcd  = "191", price = 1},
  [30] = {name = "Boisterous Bull", id = "2127", mountcd  = "193", price = 1}
  }
}


function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not (getHoldingPlayer(item.uid) == cid) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before using the item, you must first carry it in your backpack.")
    end
    local playerMountsTable = {}
    for k, data in ipairs(mountTable.mounts) do
        if not canPlayerRideMount(cid, data.mountcd) then
            table.insert(playerMountsTable, data)
        end
    end

    if #playerMountsTable > 0 then
    doSendPlayerExtendedOpcode(cid,110, json.encode({action = "OpenMountWindow", data = playerMountsTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all mounts was available in this window\nbe sure if we add new mounts in this window will open for you.")
end
    
    return true
end