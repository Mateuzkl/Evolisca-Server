local CHECK_CHANCE_PERCENT = 5

function onKill(cid, target, lastHit)
    if not isPlayer(cid) then return true end
    if not isCreature(target) or isPlayer(target) then return true end
    if not isInBotCheckArea(cid) then return true end
    if getPlayerGroupId(cid) >= 4 then return true end -- don't target staff

    if getPlayerStorageValue(cid, ATIVO_BOT_STORAGE) == 1 then return true end

    if math.random(1, 100) > CHECK_CHANCE_PERCENT then return true end
    verifyBot(cid)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Anti-Bot] You have triggered a random verification.")
    return true
end
