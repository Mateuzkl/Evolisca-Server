local achievementStorage = 679177 -- base storage for "taken" achievements

function onExtendedOpcode(cid, opcode, buffer)
    if opcode ~= 246 then return true end

    local success, raw = pcall(function() return json.decode(buffer) end)
    if not success then
        print("[Achievement] JSON decode error:", raw)
        return false
    end

    local action = raw.action
    local cat = raw.data and raw.data.cat or nil
    local name = raw.data and raw.data.name or nil

    local level = getPlayerLevel(cid)
    local melee = getPlayerSkillLevel(cid, SKILL_SWORD)
    local dis = getPlayerSkillLevel(cid, SKILL_DISTANCE)
    local magiclevel = getPlayerMagLevel(cid, true)
    local craft_level = getPlayerSkillLevel(cid, SKILL_FIST)
    local fishing_level = getPlayerSkill(cid, SKILL_FISHING)
    local craft_first_time = getPlayerStorageValue(cid, 81108)

    local SkillsTable = {
        {name = "First Step", required = 100, current = level, text = "Reach level 100", desc = "Reach level 100.", item = {{2157, 1}}},
        {name = "Adventurer", required = 500, current = level, text = "Reach level 500", desc = "Reach level 500.", item = {{2157, 5}}},
        {name = "Meleeman", required = 60, current = melee, text = "Reach melee fighting skill 60", desc = "Reach melee fighting skill 60.", item = {{2157, 5}}},
        {name = "Sharp Shooter", required = 60, current = dis, text = "Reach distance fighting skill 60", desc = "Reach distance fighting skill 60.", item = {{2157, 5}}},
        {name = "Apprentice", required = 60, current = magiclevel, text = "Reach magic level 60", desc = "Reach magic level 60.", item = {{2157, 5}}},
        {name = "Veteran Fighter", required = 1000, current = level, text = "Reach level 1000", desc = "Reach level 1000.", item = {{2157, 5}}},
        {name = "Beginner Fisherman", required = 25, current = fishing_level, text = "Reach fishing skill 25", desc = "Reach fishing skill 25.", item = {{2157, 5}}},
        {name = "First Craft", required = 1, current = craft_first_time, text = "Craft your first item", desc = "craft your first item.", item = {{2157, 5}}},
        {name = "Craft Apprentice", required = 15, current = craft_level, text = "Reach craft skill 15", desc = "Reach craft skill 15.", item = {{2157, 5}}},
        {name = "Craftsman", required = 15, current = craft_level, text = "Reach craft skill 30", desc = "Reach craft skill 30.", item = {{2157, 5}}},
        {name = "Hero of the Realm", required = 1500, current = level, text = "Reach level 1500", desc = "Reach level 1500.", item = {{2157, 5}}},
        {name = "Master of Blades", required = 90, current = melee, text = "Reach melee fighting skill 90", desc = "Reach melee fighting skill 90.", item = {{2157, 5}}},
        {name = "Sniper", required = 90, current = dis, text = "Reach distance fighting skill 90", desc = "Reach distance fighting skill 90.", item = {{2157, 5}}},
        {name = "Archmage", required = 90, current = magiclevel, text = "Reach magic level 90", desc = "Reach magic level 90.", item = {{2157, 5}}},
        {name = "Experienced Fisherman", required = 40, current = fishing_level, text = "Reach fishing skill 40", desc = "Reach fishing skill 40.", item = {{2157, 5}}},
        {name = "Fishing Master", required = 80, current = fishing_level, text = "Reach fishing skill 80", desc = "Reach fishing skill 80.", item = {{2157, 5}}},
        {name = "Master Crafter", required = 50, current = craft_level, text = "Reach craft skill 50", desc = "Reach craft skill 50.", item = {{2157, 5}}}
    }

    local hunter_table = {
        {name = "Kill 5 Trolls", current = 5, required = 5, text = "Troll Slayer", item = {{2152, 50}}},
        {name = "Kill 10 Demons", current = 4, required = 10, text = "Demon Hunter"}
    }

    local Quests_table = {
        {name = "Finish Ice Quest", current = 1, required = 1, text = "Frozen Hero"},
        {name = "Complete Annihilator", current = 0, required = 1, text = "Anni Ready"}
    }

    local Dungeons_table = {
        {name = "Run 3 Dungeons", current = 2, required = 3, text = "Crawler"},
        {name = "Beat Final Dungeon", current = 0, required = 1, text = "Survivor"}
    }

    local Npcs_table = {
        {name = "Talk to Rodo", current = 1, required = 1, text = "Story begins"},
        {name = "Talk to 5 NPCs", current = 2, required = 5, text = "Friendly Guy"}
    }

    local World_boss_table = {
        {name = "Defeat Ice Demon", current = 1, required = 1, text = "Boss Killer"},
        {name = "Defeat Earth Giant", current = 0, required = 1, text = "Next Boss"}
    }

    local Gathering_table = {
        {name = "Collect 100 Wood", current = 30, required = 100, text = "Woodcutter"},
        {name = "Mine 10 Ore", current = 5, required = 10, text = "Miner"}
    }

    local EventsTable = {
        {name = "Win CTF", current = 0, required = 1, text = "Flag Master"},
        {name = "Win Zombie Event", current = 1, required = 1, text = "Survivor"}
    }

    local categories = {
        ["Skills"] = SkillsTable,
        ["Hunter"] = hunter_table,
        ["Quests"] = Quests_table,
        ["Dungeons"] = Dungeons_table,
        ["Npcs"] = Npcs_table,
        ["World Bosses"] = World_boss_table,
        ["Gathring"] = Gathering_table,
        ["Events"] = EventsTable
    }

    -- Open empty window
    if action == "openAchivements" then
        return doSendPlayerExtendedOpcode(cid, 246, json.encode({action = "openAchivements"}))
    end

    -- Show category
    if action and categories[action] then
        local list = categories[action]
        for i, entry in ipairs(list) do
            entry.taken = getPlayerStorageValue(cid, achievementStorage + i) == 1
        end
        return doSendPlayerExtendedOpcode(cid, 246, json.encode({action = "refresh", data = list}))
    end

    -- Claim reward
    if action == "claim" and cat and name and categories[cat] then
        local list = categories[cat]
        for i, entry in ipairs(list) do
            if entry.name == name then
                if getPlayerStorageValue(cid, achievementStorage + i) == 1 then
                    doPlayerSendCancel(cid, "You already claimed this achievement.")
                    return true
                end
                if entry.current >= entry.required then
                    setPlayerStorageValue(cid, achievementStorage + i, 1)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have claimed: " .. entry.name)
                    if entry.item then
                        for _, it in ipairs(entry.item) do
                            doPlayerAddItem(cid, it[1], it[2])
                        end
                    end
                else
                    doPlayerSendCancel(cid, "You can't claim this yet.")
                end
                return doSendPlayerExtendedOpcode(cid, 246, json.encode({action = "refresh", data = list}))
            end
        end
    end

    return true
end
