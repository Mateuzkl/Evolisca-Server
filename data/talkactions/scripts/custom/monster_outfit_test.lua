local function formatChance(rawChance)
    if rawChance >= 1 then
        return string.format("%.2f%%", rawChance)
    elseif rawChance >= 0.01 then
        return string.format("%.3f%%", rawChance)
    elseif rawChance >= 0.001 then
        return string.format("%.4f%%", rawChance)
    else
        return string.format("%.5f%%", rawChance)
    end
end

function onSay(cid, words, param)
    if param == "" then
        return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Usage: !monsterinfo <monster_name>")
    end
    if exhaustion.get(cid, 679167) then
        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
        return true
    end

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

    local lootList = {}
    local seen = {}

    if bossLoot then
        local function addFromGroup(group)
			local groupCount = #group
            for _, entry in ipairs(group) do
                local id, count, chance = entry[1], entry[2], entry[3]
                local itemIds = {}

                -- Handle multiple item ids like "2497;2505"
                if type(id) == "string" and id:find(";") then
                    for splitId in string.gmatch(id, "[^;]+") do
                        table.insert(itemIds, tonumber(splitId))
                    end
                else
                    table.insert(itemIds, tonumber(id))
                end

                for _, itemId in ipairs(itemIds) do
                    local clientId = getItemInfo(itemId).clientId or 0
                    if not seen[clientId] then
                        seen[clientId] = true
                        table.insert(lootList, {clientId, formatChance(chance / groupCount), count})
                    end
                end
            end
        end

        if bossLoot.comum then addFromGroup(bossLoot.comum) end
        if bossLoot.semi_rare then addFromGroup(bossLoot.semi_rare) end
        if bossLoot.rare then addFromGroup(bossLoot.rare) end
        if bossLoot.very_hard then addFromGroup(bossLoot.very_hard) end
        if bossLoot.always then addFromGroup(bossLoot.always) end

    elseif monster.loot then
        for _, entry in pairs(monster.loot) do
            local id = entry.id or (entry.ids and entry.ids[1]) or 0
            local chance = entry.chance or 0
            local count = entry.count or 1
            local clientId = getItemInfo(id).clientId or 0
            if not seen[clientId] then
                seen[clientId] = true
                table.insert(lootList, {clientId, formatChance(chance / 1000), count})
            end
        end
    end

    local mtable = {
        name = monster.name,
        health = monster.healthMax,
        exp = monster.experience or 0,
        outfit = {
            type = outfit.type,
            auxType = outfit.auxType,
            head = outfit.head,
            body = outfit.body,
            legs = outfit.legs,
            feet = outfit.feet,
            addons = outfit.addons,
            mount = outfit.mount
        },
        loot = lootList
    }

    exhaustion.set(cid, 679167, 2)
    doSendPlayerExtendedOpcode(cid, 174, json.encode({action = "open", data = mtable}))
    return true
end
