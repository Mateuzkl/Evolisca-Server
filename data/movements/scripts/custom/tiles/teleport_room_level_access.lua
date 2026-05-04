local config = {
    -- 1
    [50003] = {
        level = 1
    },
    -- 200
    [50004] = {
        level = 200
    },
    -- 600
    [50005] = {
        level = 600
    },
    -- 1200
    [50006] = {
        level = 1200
    },
    -- 1800
    [50007] = {
        level = 1800
    },
    [50008] = {
        level = 820
    },
    [50009] = {
        level = 1000
    },
     [50010] = {
        level = 420
    },
     [50011] = {
        level = 120
    },
     [50012] = {
        level = 150
    },
     [50013] = {
        level = 2000
    },
    [50014] = {
        level = 3000
    }
}

function onStepIn(cid, item, position, fromPosition)
	if isPlayer(cid) then
        local item_aid = config[item.aid]
        if item_aid then
            if getPlayerLevel(cid) >= item_aid.level then
            else
                doTeleportThing(cid, fromPosition, true)
                doSendMagicEffect(getPlayerPosition(cid), 2)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to be level "..item_aid.level.." or higher to enter here.")
            end
        end
    end
    return true
end
