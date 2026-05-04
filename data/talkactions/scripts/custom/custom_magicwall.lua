local magicwallTable = {
  [1] = {name = "Magic Wall", cID = "2129", sID = "1497", price = 1},
  [2] = {name = "Magic Wall", cID = "40926", sID = "45895", price = 1},
  [3] = {name = "Magic Wall", cID = "40927", sID = "45896", price = 1},
  [4] = {name = "Magic Wall", cID = "40928", sID = "45897", price = 1},
  [5] = {name = "Magic Wall", cID = "40929", sID = "45898", price = 1},
  [6] = {name = "Magic Wall", cID = "40930", sID = "45899", price = 1},
  [7] = {name = "Magic Wall", cID = "40931", sID = "45900", price = 1},
  [8] = {name = "Magic Wall", cID = "40932", sID = "45901", price = 1},
  [9] = {name = "Magic Wall", cID = "40933", sID = "45902", price = 1},
  [10] = {name = "Magic Wall", cID = "40934", sID = "45903", price = 1},
  [11] = {name = "Magic Wall", cID = "40935", sID = "45904", price = 1},
  [12] = {name = "Magic Wall", cID = "40936", sID = "45905", price = 1},
  [13] = {name = "Magic Wall", cID = "40937", sID = "45906", price = 1},
  [14] = {name = "Magic Wall", cID = "40938", sID = "45907", price = 1},
  [15] = {name = "Magic Wall", cID = "40939", sID = "45908", price = 1},
  [16] = {name = "Magic Wall", cID = "40940", sID = "45909", price = 1},
  [17] = {name = "Magic Wall", cID = "40941", sID = "45910", price = 1},
  [18] = {name = "Magic Wall", cID = "40942", sID = "45911", price = 1},
  [19] = {name = "Magic Wall", cID = "40943", sID = "45912", price = 1},
  [20] = {name = "Magic Wall", cID = "40944", sID = "45913", price = 1}
}


function onSay(cid, words, param, channel)
    if getCreatureStorage(cid, PlayerStorageKeys.magicwallbuystorecheck) >= 1 then
    doSendPlayerExtendedOpcode(cid,110, json.encode({action = "OpenMagicwallWindow", data = magicwallTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "To open the Magic Wall customization list, you must first purchase the Custom Magic Wall from the store.")
end
    
    return true
end