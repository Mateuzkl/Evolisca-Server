local config = {
    [23530] = {
        rooms = {
            {
                newplayerpos = {x = 170, y = 650, z = 12},
                bossspawnpos = {x = 150, y = 647, z = 12},
                boss_from_pos = {x = 130, y = 628, z = 12},
                boss_to_pos = {x = 186, y = 670, z = 12},
                check_monster_pos = {x = 159, y = 651, z = 12}
            },
            {
                newplayerpos = {x = 103, y = 650, z = 12},
                bossspawnpos = {x = 83, y = 647, z = 12},
                boss_from_pos = {x = 64, y = 627, z = 12},
                boss_to_pos = {x = 119, y = 671, z = 12},
                check_monster_pos = {x = 92, y = 651, z = 12}
            },
            {
                newplayerpos = {x = 144, y = 706, z = 12},
                bossspawnpos = {x = 124, y = 703, z = 12},
                boss_from_pos = {x = 105, y = 684, z = 12},
                boss_to_pos = {x = 164, y = 730, z = 12},
                check_monster_pos = {x = 133, y = 707, z = 12}
            }
        },
        kick_pos = {x = 157, y = 609, z = 12},
        boss_name = "Pyro Sludge",
        mount_id = 155,
        task_points = 5,
        boss_time = 5 * 60 * 1000,
        boss_time_warning = 5 * 60 * 1000,
        total_boss_time = 10
    }
}

local function findFreeRoomTask(settings)
    for _, room in pairs(settings.rooms) do
        if not isPlayerInArea(room.boss_from_pos, room.boss_to_pos) then
            return room
        end
    end
    return false
end

local function isInPosTask(playerPos, fromPos, toPos)
    return playerPos.x >= fromPos.x and playerPos.x <= toPos.x and
           playerPos.y >= fromPos.y and playerPos.y <= toPos.y and
           playerPos.z >= fromPos.z and playerPos.z <= toPos.z
end

local boss_task1
local boss_task2

function onUse(cid, item, frompos, item2, topos)
    if not isPlayer(cid) then
        return true
    end

    if exhaustion.check(cid, 17110) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to wait " .. exhaustion.get(cid, 17110) .. " seconds to use the task portal again.")
        return true
    end

    exhaustion.set(cid, 17100, 10)
    local item_uid = config[item.uid]
    if not item_uid then
        return true
    end

    if canPlayerRideMount(cid, item_uid.mount_id) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already completed this quest.")
        return true
    end

    local room = findFreeRoomTask(item_uid)
    if not room then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "All quest rooms are busy, please try again later.")
        return true
    end

    if not room.check_monster_pos then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Error: check_monster_pos is missing in the configuration for the selected room.")
        return true
    end

    local specs = getSpectators(room.check_monster_pos, 15, 15, false)
    local player_inside = false
    local monster_there = false
    local monster_id = nil

    if specs then
        for _, pid in ipairs(specs) do
            if isPlayer(pid) then
                player_inside = true
            elseif isMonster(pid) and not getCreatureMaster(pid) then
                monster_there = true
                monster_id = pid
            end
        end
    end

    if not player_inside and monster_there then
        doRemoveCreature(monster_id)
    end

    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    if boss_task1 then
        stopEvent(boss_task1)
        boss_task1 = nil
    end
    if boss_task2 then
        stopEvent(boss_task2)
        boss_task2 = nil
    end

    doCreateDungeonMonster(item_uid.boss_name, room.bossspawnpos, getPlayerLevel(cid))
    doTeleportThing(cid, room.newplayerpos, false)
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have only " .. item_uid.total_boss_time .. " minutes to complete this quest.")
    doSendMagicEffect(room.newplayerpos, CONST_ME_TELEPORT)

    boss_task1 = addEvent(function()
        boss_task2 = addEvent(function()
            if isPlayer(cid) and isInPosTask(getCreaturePosition(cid), room.boss_from_pos, room.boss_to_pos) then
                doTeleportThing(cid, item_uid.kick_pos, false)
                doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Your time is over.")
            end
            boss_task2 = nil
        end, item_uid.boss_time_warning)

        if isPlayer(cid) and isInPosTask(getCreaturePosition(cid), room.boss_from_pos, room.boss_to_pos) then
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have only 5 minutes left in this area. Please hurry up and kill the boss.")
        end
        boss_task1 = nil
    end, item_uid.boss_time)

    return true
end
