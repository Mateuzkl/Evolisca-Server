local teleport = {
-- Fury
["Fury"] = {
    pos = {x=958, y=915, z=6},
    cancel_msg = "To start the Fury boss raid, you need one Boss Raid Parchment.",
    lvl = 1000,
    msg = "You have started the Fury Summoned Boss Raid.",
    items_to_check = {
        {41241, 1}
    }
},
    -- Bog Raider
    ["Bog Raider"] = {
        pos = {x=958, y=915, z=6},
        cancel_msg = "To start the Bog Raider boss raid, you need one Boss Raid Parchment.",
        lvl = 1000,
        msg = "You have started the Bog Raider Summoned Boss Raid.",
        items_to_check = {
            {41241, 1}
        }
    },
    -- Ghazbaran
    ["Ghazbaran"] = {
        pos = {x=958, y=915, z=6},
        cancel_msg = "To start the Ghazbaran boss raid, you need one Boss Raid Parchment.",
        lvl = 1000,
        msg = "You have started the Ghazbaran Summoned Boss Raid.",
        items_to_check = {
            {41241, 1}
        }
    },
    -- Frost Dragon
    ["Frost Dragon"] = {
        pos = {x=958, y=915, z=6},
        cancel_msg = "To start the Frost Dragon boss raid, you need one Boss Raid Parchment.",
        lvl = 1000,
        msg = "You have started the Frost Dragon Summoned Boss Raid.",
        items_to_check = {
            {41241, 1}
        }
    },
    -- Dragon Lord
    ["Dragon Lord"] = {
        pos = {x=958, y=915, z=6},
        cancel_msg = "To start the Dragon Lord boss raid, you need one Boss Raid Parchment.",
        lvl = 1000,
        msg = "You have started the Dragon Lord Summoned Boss Raid.",
        items_to_check = {
            {41241, 1}
        }
    },
    -- Dragon Lord 2
    ["Dragon Lord 2"] = {
        pos = {x=958, y=915, z=6},
        cancel_msg = "To start the Dragon Lord boss raid, you need one Boss Raid Parchment.",
        lvl = 1000,
        msg = "You have started the Dragon Lord Summoned Boss Raid.",
        items_to_check = {
            {41241, 1}
        }
    },
    -- Hydra
    ["Hydra"] = {
        pos = {x=958, y=915, z=6},
        cancel_msg = "To start the Hydra boss raid, you need one Boss Raid Parchment.",
        lvl = 1000,
        msg = "You have started the Hydra Summoned Boss Raid.",
        items_to_check = {
            {41241, 1}
        }
    }
}

function onSay(cid, words, param, channel)
    if(param == '') then
     doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Command requires param.")
     return true
 end
 if (getCreatureCondition(cid,CONDITION_INFIGHT)) or (isPlayerPzLocked(cid)) then
    doPlayerSendTextMessage(cid,MESSAGE_TYPES["green"],"You can't use this while you are in battle.")
    return true
end
local params = string.explode(param, ",")
local item_uid = teleport[params[1]]
if(item_uid) then
    if isPlayer(cid) then
        if item_uid then

            if getStorage(GlobalStorageKeys.boss_raid_parchment) >= os.time() then
                return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event has already started. You will have to wait until the boss is defeated before starting another one.") 
            end 

            local specs = getSpectators(item_uid.pos, 8, 8) 
            if(specs == nil) then
                monster_there = false
            else
                for _, pid in ipairs(specs) do
                    if(isMonster(pid)) then
                        monster_there = true
                        monster_id = pid
                    end
                end
            end
            if(monster_there) then      
              return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, there is another boss currently alive in the bosses raid area.")
          end
          if getPlayerLevel(cid) < item_uid.lvl then
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have a high enough level to start the "..params[1].." boss raid. The level requirement for this raid is "..item_uid.lvl..".")
        end  

        local iToCheck = item_uid.items_to_check
        for i = 1, #iToCheck do
            if not (getPlayerItemCount(cid, iToCheck[i][1]) >= iToCheck[i][2]) then
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_uid.cancel_msg)
                doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
                return true
            end
        end
        for i = 1, #iToCheck do
            doPlayerRemoveItem(cid, iToCheck[i][1], iToCheck[i][2])
            local tokens = getPlayerItemCount(cid,iToCheck[i][1]) - iToCheck[i][2]
            doSendPlayerExtendedOpcode(cid,90, tokens)
        end
        local function doStartEvent(count)
            if(count == 0) then
                doCreateMonster(params[1], item_uid.pos, false, true, false)
                doBroadcastMessage(""..params[1].." has been summoned at the bosses raid room!", MESSAGE_STATUS_WARNING)
            else
                doBroadcastMessage(""..params[1].." Will be summoned in " .. count .. " minute"..(count == 1 and "" or "s")..", at bosses raid room!!", MESSAGE_STATUS_WARNING)
                addEvent(doStartEvent, 1000 * 60, count - 1)
            end
            return true
        end
        doBroadcastMessage(""..params[1].." Will be summoned in 3 minutes at bosses raid room", MESSAGE_STATUS_WARNING)
        addEvent(doStartEvent, 1000 * 60, 2)
        doSetStorage(GlobalStorageKeys.boss_raid_parchment, os.time() + 190)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_uid.msg)
        local tokenb = getPlayerItemCount(cid,41241)
        doSendPlayerExtendedOpcode(cid,90, tokenb)
    end
end
end
return true
end
