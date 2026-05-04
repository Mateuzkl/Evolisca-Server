local BOOST_SYSTEM_MONSTER_NAME_STORAGE = 17571
local BOOST_SYSTEM_LOOT_BONUS_STORAGE = 17572
local BOOST_SYSTEM_EXP_BONUS_STORAGE = 17573

-- Loot blacklisted item IDs (e.g., container itself)
local ignoredList = {1987}
local function addBonusLoot(cid, position, name)
    local corpse = 0
    for i = 0, 255 do
        position.stackpos = i
        corpse = getTileThingByPos(position)
        if corpse.uid > 0 and isCorpse(corpse.uid) then
            break
        end
    end
    if corpse == 0 or corpse.uid <= 0 then return end

    local loot_bonus = getStorage(BOOST_SYSTEM_LOOT_BONUS_STORAGE)
    local monsterLoot = getMonsterLootList(name) -- assuming this exists
    local mainbp = doCreateItemEx(1987, 1)

    for _, loot in pairs(monsterLoot) do
        if not isInArray(ignoredList, loot.id) then
            local chance = loot.chance + (loot.chance * (loot_bonus / 100))
            if math.random(1, 100000) <= chance then
                local amount = loot.countmax and math.random(1, loot.countmax) or 1
                doAddContainerItem(mainbp, loot.id, amount)
            end
        end
    end

    doAddContainerItemEx(corpse.uid, mainbp)
end

-- On monster kill
function onKill(cid, target, lastHit)
    if not isMonster(target) then return true end

    local bonusMonster = getStorage(BOOST_SYSTEM_MONSTER_NAME_STORAGE)
    local targetName = string.lower(getCreatureName(target))
    if targetName ~= bonusMonster then return true end

    local monsterInfo = getMonsterInfo(targetName)
    local baseExp = monsterInfo and monsterInfo.experience or 0
    local rate = getExperienceStage(getPlayerLevel(cid))
    local expBonus = getStorage(BOOST_SYSTEM_EXP_BONUS_STORAGE)
    local exp = math.ceil(baseExp * rate * (expBonus / 100))

    doPlayerAddExperience(cid, exp)
    addEvent(addBonusLoot, 10, cid, getThingPos(target), targetName)
    addEvent(doSendAnimatedText, 50, getThingPos(cid), "+" .. exp .. " exp", TEXTCOLOR_LIGHTBLUE)

    return true
end
