function onStepIn(cid, item, position, fromPosition)
    for i = 17000, 17600 do
        local pos = getThingPos(i)
        if not isPlayer(getTopCreature(pos).uid) then
            doTeleportThing(cid, pos)
          --  doCreatureSay(cid, 'Using a tool to cast spells or to keep your character online is ok.', 19, false, cid)
            doSendMagicEffect(position, CONST_ME_TELEPORT)
             setPlayerStorageValue(cid, PlayerStorageKeys.player_in_training, 1)
            doSendMagicEffect(pos, CONST_ME_TELEPORT)
            return
        end
    end
    doTeleportThing(cid, fromPosition, true)
    doCreatureSay(cid, 'All training slots are busy now try again later', 19, false, cid)
    doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
    return true
end