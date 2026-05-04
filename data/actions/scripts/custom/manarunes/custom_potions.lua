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
    local leveingExtra = math.floor((lvl * 2) / 4)
local leveingExtrap = math.floor(((lvl * 2) / 4) / 2)
local health_negitav = 0
local consumablePerc = getPlayerStorageValue(cid, PlayerStorageKeys.consumable_spell)

if consumablePerc > 0 then
    health_negitav = 0.30
else
    health_negitav = 1
end

    if isInArray({4, 8, 12}, getPlayerVocation(cid)) then
    if mlvl >= 15 then
        mlvl = 15 
    end
end
    if isInArray({3, 7, 11}, getPlayerVocation(cid)) then
    if mlvl >= 50 then
        mlvl = 50 
    end
end

    local min = (lvl / 4) + (mlvl * 4) * 1
    local max = (lvl / 4) + (mlvl * 5) * 1.5

   --[[ local knight_min = (lvl*1.2 + mlvl*2)
    local knight_max = (lvl*1.2 + mlvl*2)

    local paladin_min = (lvl*0.6 + mlvl) 
    local paladin_max = (lvl*0.6 + mlvl)]]-- old 

     local paladin_min = (lvl*1.2 + mlvl*2)
    local paladin_max = (lvl*1.2 + mlvl*2)

    local knight_min = (lvl*0.80 + mlvl*1.5) 
    local knight_max = (lvl*0.80 + mlvl*1.5)

    local healing_increase = getPlayerHealingRuneIncrease(cid)*30
    local mana_increase = getPlayerManaRuneIncrease(cid)*30
    local upgraded = getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_mana_rune)
    local upgradedh = getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_healing_rune)

local POTIONS = { 
[8472] = {empty = 7635, splash = 3, health = {paladin_min*1.2 + (healing_increase), paladin_max*2 + (healing_increase)}, mana = {134 + min + (mana_increase), 200 + max + (mana_increase)}, level = 8, effect = {0, 13}, vocations = {3, 7, 11}, vocStr = "paladins", Postionsay = "Aaaah..."}, -- great spirit potion
[26030] = {empty = 7635, splash = 3, health = {paladin_min*1.5 + (healing_increase), paladin_max*2.5 + (healing_increase)}, mana = {534 + min + (mana_increase), 667 + max + (mana_increase)}, level = 150, effect = {0, 13}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- ultimate spirit rune
[2281] = {empty = 7635, splash = 3, health = {paladin_min*2 + (healing_increase), paladin_max*3 + (healing_increase)}, mana = {867 + min + (mana_increase), 1000 + max + (mana_increase)}, level = 600,effect = {0, 13}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Legendary spirit rune
[2283] = {empty = 7635, splash = 3, health = {paladin_min*2.8 + (healing_increase), paladin_max*4 + (healing_increase)}, mana = {1200 + min + (mana_increase), 1334 + max + (mana_increase)}, level = 1000, effect = {0, 13}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Adventure spirit rune
[2280] = {empty = 7635, splash = 3, health = {paladin_min*3.5 + (healing_increase), paladin_max*4.5 + (healing_increase)}, mana = {1534 + min + (mana_increase), 1667 + max + (mana_increase)}, level = 1500, effect = {0, 13}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Adventure spirit rune
[2282] = {empty = 7635, splash = 3, health = {paladin_min*4.0 + (healing_increase+upgradedh+leveingExtra)*health_negitav, paladin_max*4.5 + (healing_increase+upgradedh+leveingExtra)*health_negitav}, mana = {1918 + min + (mana_increase+upgraded+leveingExtra)*health_negitav, 2084 + max + (mana_increase+upgraded+leveingExtra)*health_negitav}, level = 2000, effect = {0, 13}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Adventure spirit rune
[2284] = {empty = 7635, splash = 3, health = {paladin_min*4.2 + (healing_increase+upgradedh+leveingExtra)*health_negitav, paladin_max*5 + (healing_increase+upgradedh+leveingExtra)*health_negitav}, mana = {2000 + min + (mana_increase+upgraded+leveingExtra)*health_negitav, 2300 + max + (mana_increase+upgraded+leveingExtra)*health_negitav}, level = 2500, effect = {0, 13}, vocations = {3, 7, 11}, vocStr = "paladins"}, -- Adventure spirit rune

[7588] = {empty = 7635, splash = 2, health = {knight_min*1.2 + (healing_increase), knight_max*2 + (healing_increase)}, level = 8, effect = {0, 14}, vocations = {4, 8, 12},  vocStr = "knights", Postionsay = "Aaaah..."}, --ultimate health potion
[7591] = {empty = 7635, splash = 2, health = {knight_min*2.3 + (healing_increase), knight_max*3 + (healing_increase)}, level = 150, effect = {0, 14}, vocations = {4, 8, 12},  vocStr = "knights"}, -- ultimate health rune
[8473] = {empty = 7635, splash = 2, health = {knight_min*3.2 + (healing_increase), knight_max*4 + (healing_increase)}, level = 600, effect = {0, 14}, vocations = {4, 8, 12}, vocStr = "knights"}, -- Legendary health rune
[26031] = {empty = 7635, splash = 2, health = {knight_min*4.2 + (healing_increase), knight_max*5 + (healing_increase)}, level = 1000, effect = {0, 14}, vocations = {4, 8, 12},  vocStr = "knights"}, -- Adventure health rune
[2272] = {empty = 7635, splash = 2, health = {knight_min*5.2 + (healing_increase), knight_max*6 + (healing_increase)}, level = 1500, effect = {0, 14}, vocations = {4, 8, 12},  vocStr = "knights"}, -- Adventure health rune
[2275] = {empty = 7635, splash = 2, health = {knight_min*5.5 + (healing_increase+upgradedh+leveingExtra), knight_max*7 + (healing_increase+upgradedh+leveingExtra)}, level = 2000, effect = {0, 14}, vocations = {4, 8, 12},  vocStr = "knights"}, -- Adventure health rune
[2276] = {empty = 7635, splash = 2, health = {knight_min*6 + (healing_increase+upgradedh+leveingExtra), knight_max*8 + (healing_increase+upgradedh+leveingExtra)}, level = 2500, effect = {0, 14}, vocations = {4, 8, 12},  vocStr = "knights"}, -- Adventure health rune

[7620] = {empty = 7635, splash = 7, mana = {267 + min + (mana_increase), 340 + max + (mana_increase)}, level = 8, effect = {0, 12}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids", Postionsay = "Aaaah..."}, -- great mana potion
[7589] = {empty = 7635, splash = 7, mana = {867 + min + (mana_increase), 1000 + max + (mana_increase)}, level = 150,  effect = {0, 12}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- ultimate mana rune
[7590] = {empty = 7635, splash = 7, mana = {1200 + min + (mana_increase), 1334 + max + (mana_increase)}, level = 600,  effect = {0, 12}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Legendary mana rune
[26029] = {empty = 7635, splash = 7, mana = {1867 + min + (mana_increase), 2000 + max + (mana_increase)}, level = 1000,  effect = {0, 12}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Adventure mana rune
[2297] = {empty = 7635, splash = 7, mana = {2200 + min + (mana_increase), 2350 + max + (mana_increase)}, level = 1500,  effect = {0, 12}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Adventure mana rune
[2296] = {empty = 7635, splash = 7, mana = {2800 + min + (mana_increase+upgraded+leveingExtra), 2950 + max + (mana_increase+upgraded+leveingExtra)}, level = 2000,  effect = {0, 12}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Adventure mana rune
[2299] = {empty = 7635, splash = 7, mana = {3500 + min + (mana_increase+upgraded+leveingExtra), 3750 + max + (mana_increase+upgraded+leveingExtra)}, level = 2500,  effect = {0, 12}, vocations = {1, 2, 5, 6, 9, 10},  vocStr = "sorcerers and druids"}, -- Adventure mana rune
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
    if potion.effect[1] > 0 then
    doSendAuraAnimation(cid, potion.effect[1])
end
exhaustion.set(cid, config.storage, config.time)
    --local level = (getPlayerLevel(cid) -120) /2
    local health = potion.health
    if(health and not doCreatureAddHealth(itemEx.uid, math.ceil(math.random((health[1]), (health[2]))))) then
        return false
    end
    --local level = (getPlayerLevel(cid) -120) /2
    local mana = potion.mana 
    if(mana and not doPlayerAddMana(itemEx.uid, math.ceil(math.random((mana[1]), (mana[2]))))) then
        return false
    end


    doAddCondition(cid, exhaust)
    if(not potion.empty or config.removeOnUse) and getCreatureStorage(cid, PlayerStorageKeys.player_in_dungeon) <= 0 then
        doRemoveItem(item.uid,1)
        return true
    end

    return true
end 