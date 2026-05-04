local config = {
    removeOnUse = "yes",
usableOnTarget = "no", -- can be used on target? (fe. healing friend)
splashable = "no",
realAnimation = "no", -- make text effect visible only for players in range 1x1
healthMultiplier = 1.0,
storage = PlayerStorageKeys.manarunes_exhaustion,
time = 0.8,
manaMultiplier = 1.0
}

config.removeOnUse = getBooleanFromString(config.removeOnUse)
config.usableOnTarget = getBooleanFromString(config.usableOnTarget)
config.splashable = getBooleanFromString(config.splashable)
config.realAnimation = getBooleanFromString(config.realAnimation)
--effect = {31, 44},


local exhaust = createConditionObject(CONDITION_EXHAUST)
setConditionParam(exhaust, CONDITION_PARAM_TICKS, (getConfigInfo('timeBetweenExActions') - 70))

function onUse(cid, item, fromPosition, itemEx, toPosition)
    local lvl = getPlayerLevel(cid)
    local mlvl = getPlayerMagLevel(cid)
    local min = (lvl / 4) + (mlvl * 4) * 1
    local max = (lvl / 4) + (mlvl * 5) * 1.5

    local knight_min = (lvl*1.2 + mlvl*2)
    local knight_max = (lvl*1.2 + mlvl*2)

local POTIONS = { 
[8472] = {empty = 7635, splash = 3, health = {knight_min*1.5, knight_max*2.5}, mana = {110, 190}, level = 120, effect = {32, 40}, vocations = {3, 7, 11}, vocStr = "paladins", Postionsay = "Aaaah..."}, -- great spirit potion
[26030] = {empty = 7635, splash = 3, health = {knight_min*2.5, knight_max*3.5}, mana = {160, 250}, level = 280,  effect = {110, 190}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- ultimate spirit rune
[2281] = {empty = 7635, splash = 3, health = {knight_min*3.5, knight_max*4.5}, mana = {280, 400}, level = 400, effect = {110, 190}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Legendary spirit rune
[2278] = {empty = 7635, splash = 3, health = {knight_min*4.5, knight_max*5.5}, mana = {350, 500}, level = 520,  effect = {110, 190}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Adventure spirit rune
[2280] = {empty = 7635, splash = 3, health = {knight_min*5, knight_max*7}, mana = {350, 500}, level = 520,  effect = {110, 190}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Adventure spirit rune
[2282] = {empty = 7635, splash = 3, health = {knight_min*4.5, knight_max*5.5}, mana = {350, 500}, level = 520,  effect = {110, 190}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Adventure spirit rune
[2284] = {empty = 7635, splash = 3, health = {knight_min*5, knight_max*7}, mana = {350, 500}, level = 520,  effect = {110, 190}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Adventure spirit rune

[7588] = {empty = 7635, splash = 2, health = {knight_min*1.2, knight_max*2}, level = 8, effect = {110, 190}, vocations = {4, 8, 12},  vocStr = "knights", Postionsay = "Aaaah..."}, --ultimate health potion
[7591] = {empty = 7635, splash = 2, health = {knight_min*2.3, knight_max*3}, level = 150, effect = {110, 190}, vocations = {4, 8, 12},  vocStr = "knights"}, -- ultimate health rune
[8473] = {empty = 7635, splash = 2, health = {knight_min*3.2, knight_max*4}, level = 600, effect = {110, 190}, vocations = {4, 8, 12}, vocStr = "knights"}, -- Legendary health rune
[26031] = {empty = 7635, splash = 2, health = {knight_min*4.2, knight_max*5}, level = 1000, effect = {110, 190}, vocations = {4, 8, 12},  vocStr = "knights"}, -- Adventure health rune
[2272] = {empty = 7635, splash = 2, health = {knight_min*5.2, knight_max*6}, level = 1500, effect = {110, 190}, vocations = {4, 8, 12},  vocStr = "knights"}, -- Adventure health rune
[2275] = {empty = 7635, splash = 2, health = {knight_min*5.5, knight_max*7}, level = 2000, effect = {110, 190}, vocations = {4, 8, 12},  vocStr = "knights"}, -- Adventure health rune
[2276] = {empty = 7635, splash = 2, health = {knight_min*6, knight_max*8}, level = 2500, effect = {110, 190}, vocations = {4, 8, 12},  vocStr = "knights"}, -- Adventure health rune

[7620] = {empty = 7635, splash = 7, mana = {200 + min, 267 + max}, level = 8, effect = {110, 190}, vocations = {1, 2, 5, 6},  vocStr = "sorcerers and druids", Postionsay = "Aaaah..."}, -- great mana potion
[7589] = {empty = 7635, splash = 7, mana = {734 + min, 867 + max}, level = 150, effect = {110, 190}, vocations = {1, 2, 5, 6},  vocStr = "sorcerers and druids"}, -- ultimate mana rune
[7590] = {empty = 7635, splash = 7, mana = {1000 + min, 1134 + max}, level = 600, effect = {32, 12}, vocations = {1, 2, 5, 6},  vocStr = "sorcerers and druids"}, -- Legendary mana rune
[26029] = {empty = 7635, splash = 7, mana = {1667 + min, 1800 + max}, level = 1000, effect = {110, 190}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Adventure mana rune
[2297] = {empty = 7635, splash = 7, mana = {2000 + min, 2134 + max}, level = 1500, effect = {110, 190}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Adventure mana rune
[2296] = {empty = 7635, splash = 7, mana = {2500 + min, 2668 + max}, level = 2000, effect = {110, 190}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Adventure mana rune
[2299] = {empty = 7635, splash = 7, mana = {3125 + min, 3335 + max}, level = 2500, effect = {30, 238}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Adventure mana rune
}

    local potion = POTIONS[item.itemid]
    if(not potion) then
        return false
    end

if exhaustion.check(cid, config.storage) then
        return doPlayerSendCancel(cid, "You are exhausted.")
    end

    if(not config.usableOnTarget and cid ~= itemEx.uid) then
        if(not config.splashable) then
            return false
        end

        if(toPosition.x == CONTAINER_POSITION) then
            toPosition = getThingPos(item.uid)
        end

        doDecayItem(doCreateItem(2016, potion.splash, toPosition))
        return true
    end

    if(hasCondition(cid, CONDITION_EXHAUST_HEAL)) then
        doPlayerSendDefaultCancel(cid, RETURNVALUE_YOUAREEXHAUSTED)
        return true
    end

    if(((potion.level and getPlayerLevel(cid) < potion.level) or (potion.vocations and not isInArray(potion.vocations, getPlayerVocation(cid)))) and
        not getPlayerCustomFlagValue(cid, PLAYERCUSTOMFLAG_GAMEMASTERPRIVILEGES))
    then
        doCreatureSay(itemEx.uid, "Only " .. potion.vocStr .. (potion.level and (" of level " .. potion.level) or "") .. " or above may use this rune.", TALKTYPE_ORANGE_1)
        return true
    end
    local effect = potion.effect
    local pos = getThingPos(itemEx.uid)
    doSendMagicEffect(pos, potion.effect[2])
    doSendAuraAnimation(cid, potion.effect[1])
exhaustion.set(cid, config.storage, config.time)
    --local level = (getPlayerLevel(cid) -120) /2
    local increase = 1
    local health = potion.health
    if(health and not doCreatureAddHealth(itemEx.uid, math.ceil(math.random((health[1])+((health[1])*increase/100), (health[2])+((health[2])*increase/100))))) then
        return false
    end
    --local level = (getPlayerLevel(cid) -120) /2
    local mana = potion.mana 
    if(mana and not doPlayerAddMana(itemEx.uid, math.ceil(math.random((mana[1])+((mana[1])*increase/100), (mana[2])+((mana[2])*increase/100))))) then
        return false
    end


    doAddCondition(cid, exhaust)
    if(not potion.empty or config.removeOnUse) then
        doRemoveItem(item.uid,1)
        return true
    end

    return true
end 