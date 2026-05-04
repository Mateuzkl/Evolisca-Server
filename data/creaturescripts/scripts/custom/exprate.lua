local config = {
    potion_storage = PlayerStorageKeys.Exp_potion_time,
    potion_exp_rate = 0.25,    -- 1 extra exp rate means (normal + extra)
--*********************************************************************
    world_exp_storage = GlobalStorageKeys.world_exp_storage,
    world_exp_rate = 1,
--*********************************************************************
    orb_exp_storage = PlayerStorageKeys.orb_extra_exp_storage_time,
    orb_exp_rate = 0.50,
--*********************************************************************
    dunge_potion_storage = PlayerStorageKeys.dungeon_exp_potion,
    dunge_potion_rate = 0.50,
--*********************************************************************
    event_potion_storage = PlayerStorageKeys.event_exp_potion,
    event_potion_rate = 0.75,
--*********************************************************************
    roulette_potion_storage = PlayerStorageKeys.roulette_exp_potion,
    roulette_potion_rate = 2.0,
--*********************************************************************

    normal_exp_rate = 0
}


function onThink(cid)
    local exp_rate_potion = 0
    local exp_rate_globale = 0
    local exp_rate_20_potion = 0
    local exp_rate_orb = 0
    local dunge_exp_rate_potion = 0
    local event_exp_rate_potion = 0
    local roulette_exp_rate_potion = 0
    if isPlayer(cid) then
        if getPlayerStorageValue(cid, config.potion_storage) >= os.time() then
            exp_rate_potion = config.potion_exp_rate
            else
               exp_rate_potion = 0
        end

        if getPlayerStorageValue(cid, config.roulette_potion_storage) >= os.time() then
            roulette_exp_rate_potion = config.roulette_potion_rate
            else
               roulette_exp_rate_potion = 0
        end

         if getPlayerStorageValue(cid, config.event_potion_storage) >= os.time() then
            event_exp_rate_potion = config.event_potion_rate
            else
               event_exp_rate_potion = 0
        end

        if getPlayerStorageValue(cid, config.dunge_potion_storage) >= os.time() then
            dunge_exp_rate_potion = config.dunge_potion_rate
            else
               dunge_exp_rate_potion = 0
        end

        if getStorage(config.world_exp_storage) >= os.time() then
            exp_rate_globale = config.world_exp_rate
            else
                exp_rate_globale = 0
            end

        if getPlayerStorageValue(cid, config.orb_exp_storage) >= os.time() then
            exp_rate_orb = config.orb_exp_rate
            else
                exp_rate_orb = 0
            end

            if getStorage(GlobalStorageKeys.endgame_amulet_light_storage) >= os.time() then
            doPlayerSetStorageValue(cid, PlayerStorageKeys.end_game_amulet_damage, 1)
            else
              doPlayerSetStorageValue(cid, PlayerStorageKeys.end_game_amulet_damage, 0)
            end

            doPlayerSetRate(cid, SKILL__LEVEL, 1 + exp_rate_globale + exp_rate_potion + exp_rate_20_potion + exp_rate_orb + dunge_exp_rate_potion + event_exp_rate_potion + roulette_exp_rate_potion)
    end
    return true
end


function onLogin(cid)
     if isPlayer(cid) then
        local potion_time = tonumber(getPlayerStorageValue(cid, config.potion_storage)- os.time()) 
        local Global_Exp_time = tonumber(getStorage(config.world_exp_storage)- os.time())
        local dung_potion_time = tonumber(getPlayerStorageValue(cid, config.dunge_potion_storage)- os.time()) 

local test = {
 {id = 1, img = "exp_boost", tooltip = "Exp Boost\nYou have been increased your EXP Rate by 100%", isTimed = true, time = potion_time}
}

local dungeon_icon = {
     {id = 8, img = "buff_exp_3", tooltip = "Dung Exp Boost\nYou have been increased your EXP Rate by 50%", isTimed = true, time = dung_potion_time}
}

local Global_Exp_Boost = {
  {id = 3, img = "global_exp", tooltip = "Global Exp Boost\nWe have been increased your EXP Rate by 50%", isTimed = true, time = Global_Exp_time}
}

        if getPlayerStorageValue(cid, config.potion_storage) >= os.time() then
               doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = test}))
        end
        if getPlayerStorageValue(cid, config.dunge_potion_storage) >= os.time() then
               doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = dungeon_icon}))
        end
        if getStorage(config.world_exp_storage) >= os.time() then
               doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Exp_Boost}))
        end
    end
    return true
end