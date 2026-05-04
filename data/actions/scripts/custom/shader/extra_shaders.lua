local shaderTable = {
 [1] = {name = "White Rage", id = "White Rage", mountcd  = "1", price = 1},
 [2] = {name = "Green Rage", id = "Green Rage", mountcd  = "2", price = 1},
 [3] = {name = "Red Rage", id = "Red Rage", mountcd  = "3", price = 1},
 [4] = {name = "Black Rage", id = "Black Rage", mountcd  = "4", price = 1},
 [5] = {name = "sun", id = "sun", mountcd  = "5", price = 1},
 [6] = {name = "cosmos", id = "cosmos", mountcd  = "6", price = 1},
 [7] = {name = "blood", id = "blood", mountcd  = "7", price = 1},
 [8] = {name = "Night", id = "Night", mountcd  = "8", price = 1},
 [9] = {name = "Blue Galaxy", id = "Blue Galaxy", mountcd  = "9", price = 1},
 [10] = {name="Retro", id="Retro", mountcd  = "10", price = 1},
 [11] = {name="Galaxy Colors", id="Galaxy Colors", mountcd  = "11", price = 1},
 [12] = {name="Shimmering", id="Shimmering", mountcd  = "12", price = 1},
 [13] = {name="Drunk", id="Drunk", mountcd  = "13", price = 1},
 [14] = {name="stars", id="stars", mountcd  = "14", price = 1},
 [15] = {name="gold", id="gold", mountcd  = "15", price = 1},
 [16] = {name="rainbow", id="rainbow", mountcd  = "16", price = 1},
 [17] = {name="static", id="static", mountcd  = "17", price = 1},
 [18] = {name="purplesky", id="purplesky", mountcd  = "18", price = 1},
 [19] = {name="camouflage", id="camouflage", mountcd  = "19", price = 1},
 [20] = {name="ice", id="ice", mountcd  = "20", price = 1},
 [21] = {name="purpleneon", id="purpleneon", mountcd  = "21", price = 1},
 [22] = {name="glitch", id="glitch", mountcd  = "22", price = 1},
 [23] = {name="Galaxy", id="Galaxy", mountcd  = "23", price = 1},
 [24] = {name="Circle Shine", id="Circle Shine", mountcd  = "24", price = 1},
 [25] = {name="Flaming", id="Flaming", mountcd  = "25", price = 1}
}


function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not (getHoldingPlayer(item.uid) == cid) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before using the item, you must first carry it in your backpack.")
    end

    local playershaderTable = {}
    for k, data in ipairs(shaderTable) do
        if not canPlayerWearShader(cid, data.mountcd) then
            table.insert(playershaderTable, data)
        end
    end

    if #playershaderTable > 0 then
    doSendPlayerExtendedOpcode(cid,110, json.encode({action = "OpenShaderWindow", data = playershaderTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all shaders was available in this window\nbe sure if we add new shaders in this window will open for you.")
end
    
    return true
end

