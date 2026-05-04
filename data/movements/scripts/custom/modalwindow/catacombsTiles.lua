local config = {
                [6661] = {{x = 1305, y = 891, z = 8}, CONST_ME_METEORITE, 'Cirith Deposit'},
               
               
                }

function onStepIn(cid, item, position, fromPosition)
        if(not isPlayer(cid)) then
        return true
    end

local catacombsConfig = config[item.uid]
if not catacombsConfig then
    return true
end

if getCreatureStorage(cid, item.uid) < 1 then
    doCreatureSetStorage(cid, item.uid, 1)
    doCreatureSay(cid, 'It looks like a teleporter.', TALKTYPE_MONSTER)
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, 'You have unlocked Catacomb Teleporter: ' .. catacombsConfig[3] .. '.')
    doSendMagicEffect(catacombsConfig[1], catacombsConfig[2])
end
return true
end