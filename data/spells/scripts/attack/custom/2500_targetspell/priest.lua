-- Minimum amount of magic missiles
local minMissiles = 3
local effects = {
    distance = {67, 68, 98,101,109},
    magic = {304,304,304,304},
}
local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ICEDAMAGE)

function onGetFormulaValues(cid, level, skill, attack)
    local magLevel = getPlayerMagLevel(cid)
    local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.70
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.70
    return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local function arcaneDamage(player, var, target, missileEffectpos, animationroll)

    local creature = target
    if isPlayer(player) then
		if isCreature(creature) then
			local crPos = getCreaturePosition(creature)
			local neweffect = effects.magic[math.random(#effects.magic)]
			local neweffectd = effects.distance[math.random(#effects.distance)]
			doSendDistanceShoot(missileEffectpos, crPos, neweffectd)
			if animationroll == 1 then
				doSendMagicEffect(crPos, neweffect)
			end
			doCombat(player, combat, var)
		end
	end
    return true
end

local function arcaneBolt(player, var, target, count)
    local creature = target
    if isPlayer(player) then
		if isCreature(creature) then
        local playerpos = getCreaturePosition(player)
        local creaturepos = getCreaturePosition(creature)
        local missileEffectpos = playerpos
        local differencey = playerpos.y - creaturepos.y -- positive = N, negative = S
        local differencex = playerpos.x - creaturepos.x -- positive = W, negative = E
        local ymodifier = 0
        local xmodifier = 0
        local animationroll = 0
        -- Cycle between each side of player depending if missile is even or odd
        if count % 2 == 0 then -- even
            if differencey > 0 then -- Target it to the N
                xmodifier = xmodifier + 1
                if math.random(1,2) == 2 then
                    ymodifier = ymodifier - 1
                end
            elseif differencey < 0 then -- Target is to the S
                xmodifier = xmodifier - 1
                if differencey < -1 or math.random(1,2) == 2 then -- Force if 1sqm away due to client perspective
                    ymodifier = ymodifier + 1
                end
            end
            if differencex < 0 then -- Target is to the E
                ymodifier = ymodifier + 1
                if differencex < -1 or math.random(1,2) == 2 then -- Force if 1sqm away due to client perspective
                    xmodifier = xmodifier + 1
                end
            elseif differencex > 0 then -- Target is to the W
                ymodifier = ymodifier - 1
                if math.random(1,2) == 2 then
                    xmodifier = xmodifier - 1
                end
            end
        else -- odd
            animationroll = 1
            if differencey > 0 then -- Target it to the N
                xmodifier = xmodifier - 1
                if math.random(1,2) == 2 then
                    ymodifier = ymodifier - 1
                end
            elseif differencey < 0 then -- Target is to the S
                xmodifier = xmodifier + 1
                if differencey < -1 or math.random(1,2) == 2 then -- Force if 1sqm away due to client perspective
                    ymodifier = ymodifier + 1
                end
            end
            if differencex < 0 then -- Target is to the E
                ymodifier = ymodifier - 1
                if differencex < -1 or math.random(1,2) == 2 then -- Force if 1sqm away due to client perspective
                    xmodifier = xmodifier + 1
                end
            elseif differencex > 0 then -- Target is to the W
                ymodifier = ymodifier + 1
                if math.random(1,2) == 2 then
                    xmodifier = xmodifier - 1
                end
            end
        end
        missileEffectpos.x = missileEffectpos.x + xmodifier
        missileEffectpos.y = missileEffectpos.y + ymodifier
        local neweffectd = effects.distance[math.random(#effects.distance)]
		doSendDistanceShoot(getCreaturePosition(player), missileEffectpos, neweffectd)
        addEvent(arcaneDamage, 100, player, var, creature, missileEffectpos, animationroll)
		end
	end
    return true
end

function onCastSpell(cid, var)
    local target = getCreatureTarget(cid)
    local missileCount = 3 -- extra missile every 20 magic levels
    local count = 1

 if (target ~= false) then
            if(math.random(1,100) <= 8) then
            doStunCreature(target, 1000)
        end
    for i = 1, missileCount do
        addEvent(arcaneBolt, 100 * (i - 1), cid, var, target, count)
        count = count + 1
    end
end
    return true
end
