local config = {
    miningItemId = 21724,
    requiredTool = 45708,
    reward = {46067, 1},
    transferTo = 21384,
    levelRequired = 10,
    exhaustStorage = 16101,
    exhaustTime = 5, -- seconds
    successChance = 10, -- 10% chance to get item
    spawnMonsterOnFail = "Vile Grandmaster",
    spawnCountRange = {4, 5} -- spawn between 4 to 5 monsters
}

local function getRandomNearbyPos(centerPos)
    return {
        x = centerPos.x + math.random(-1, 1),
        y = centerPos.y + math.random(-1, 1),
        z = centerPos.z
    }
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if item.itemid ~= config.requiredTool then
        return doPlayerSendCancel(cid, "You must use a Darklight Pick.")
    end

    if itemEx.itemid ~= config.miningItemId then
        return doPlayerSendCancel(cid, "This tool cannot be used here.")
    end

    if exhaustion.check(cid, config.exhaustStorage) then
        return doPlayerSendCancel(cid, "You are exhausted.")
    end
    exhaustion.set(cid, config.exhaustStorage, config.exhaustTime)

    local skill = getPlayerSkillLevel(cid, SKILL_FIST)
    if skill < config.levelRequired then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need crafting skill " .. config.levelRequired .. " or higher.")
        doSendMagicEffect(toPosition, CONST_ME_POFF)
        return false
    end

    local roll = math.random(1, 100)
    if roll <= config.successChance then
        doTransformItem(itemEx.uid, config.transferTo)
        doSendMagicEffect(toPosition, CONST_ME_MAGIC_GREEN)
        doPlayerAddItem(cid, config.reward[1], config.reward[2], false)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You successfully extracted a " .. getItemNameById(config.reward[1]) .. ".")
    else
        doSendMagicEffect(toPosition, CONST_ME_POFF)
        local spawnCount = math.random(config.spawnCountRange[1], config.spawnCountRange[2])
        for i = 1, spawnCount do
    local tries = 0
    local spawnPos

    repeat
        spawnPos = getRandomNearbyPos(getThingPos(itemEx.uid))
        tries = tries + 1
    until isWalkable(spawnPos) and getTopCreature(spawnPos).uid == 0 or tries >= 10

    if tries < 10 then
        doCreateMonster(config.spawnMonsterOnFail, spawnPos)
    end
end
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You've disturbed something... several fury spirits have awakened!")
    end

    return true
end