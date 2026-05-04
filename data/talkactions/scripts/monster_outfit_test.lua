function onSay(cid, words, param)
    print("messodddd0")
    if param == "" then
        return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Usage: !monsterinfo <monster_name>")
    end
print("messo100")
    local name = param:lower()
    local bossLoot = REWARDCHEST.bosses[name]
    local monster = getMonsterInfo(param)
    local outfit = getOutfitOTC(param)

    if not monster then
        return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Monster not found: " .. param)
    end

    if not outfit then
        return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Outfit not found for: " .. param)
    end
print("messo00")
    local lootText = ""
    if bossLoot then
        local function parseLootGroup(groupName, items)
            local lines = {"\n[" .. groupName:gsub("_", " "):upper() .. "]"}
            for _, entry in ipairs(items) do
                local id, count, chance = entry[1], entry[2], entry[3]
                table.insert(lines, string.format("- %dx %d (%.2f%%)", count, id, chance / 100))
            end
            return table.concat(lines, "\n")
        end

        print("messo1")

        if bossLoot.comum then lootText = lootText .. parseLootGroup("comum", bossLoot.comum) end
        if bossLoot.semi_rare then lootText = lootText .. parseLootGroup("semi_rare", bossLoot.semi_rare) end
        if bossLoot.rare then lootText = lootText .. parseLootGroup("rare", bossLoot.rare) end
        if bossLoot.very_hard then lootText = lootText .. parseLootGroup("very_hard", bossLoot.very_hard) end
        if bossLoot.always then lootText = lootText .. parseLootGroup("always", bossLoot.always) end
print("messo2")
    else
        local loot = monster.loot
        local lines = {}
        if type(loot) == "table" then
            for _, entry in pairs(loot) do
                local id = entry.id or (entry.ids and entry.ids[1]) or 0
                local chance = entry.chance or 0
                local count = entry.count or 1
                table.insert(lines, string.format("- %dx %d (%.2f%%)", count, id, chance / 100))
            end
        end
        lootText = #lines > 0 and table.concat(lines, "\n") or "None"
    end
print("messo3")
    local msg = string.format(
        "Monster Info:\n\nName: %s\nHealth: %d\n\nOutfit:\nType: %d\nAuxType: %d\nHead: %d\nBody: %d\nLegs: %d\nFeet: %d\nAddons: %d\nMount: %d\n\nLoot:\n%s",
        monster.name, monster.healthMax,
        outfit.type, outfit.auxType, outfit.head, outfit.body, outfit.legs, outfit.feet, outfit.addons, outfit.mount,
        lootText
    )


    doPlayerPopupFYI(cid, msg)
    return true
end
