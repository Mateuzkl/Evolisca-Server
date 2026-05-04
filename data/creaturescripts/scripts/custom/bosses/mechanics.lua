local config = {
	mechanicsTypes = {
		[1] = {name = "avalanche", effect = 41, distanceEffect = {41,28}, radiusX = 6, radiusY = 6, warningId = {443,438}, count = 30},
		[2] = {name = "barrier", effect = 201, distanceEffect = {41,39}, radiusX = 6, radiusY = 6, warningId = 222, count = 100},
		[3] = {name = "ultimate", effect = 215, distanceEffect = {94,90}, radiusX = 6, radiusY = 6, warningId = 443, count = 8},
		[4] = {name = "tears", effect = 312, distanceEffect = {41}, d2 = {97,90,88,87,111,110,113,114,115,116,106}, radiusX = 7, radiusY = 7, warningId = 438, count = 3, counthits = 40},
	},
	monsterMechanics = {
		["cerberus"] = {2},
		["incendrax"] = {2,4},
		["ormathulak"] = {1,3},
		["dead lord"] = {1,3},
		["glaciel"] = {1,2},
		["rexxar"] = {1,4},
	},
	HPToStart = {90,75,60,40,20},
	HPToCheck = {75,60,40,20,0},
	chance = 80 -- of 1000
}
protectionMechanics = {}
local mainDelay = 5000
local delay = 0
function inToProtectionMech(mobId)
		if protectionMechanics[mobId] and isCreature(mobId) then
			protectionMechanics[mobId] = protectionMechanics[mobId] + 1
		else
			protectionMechanics[mobId] = 1
		end
end

function protectionChecker(mobId)
	if protectionMechanics[mobId] and isCreature(mobId) then
		local count = protectionMechanics[mobId]
			if count <= config.mechanicsTypes[2].count then
				protectionMechanics[mobId] = protectionMechanics[mobId] + 3.5
				return true
			else
				protectionMechanics[mobId] = nil
				local creature = isCreature(mobId)
				if creature then
						doSendMagicEffect(getCreaturePosition(mobId), 299)
						doCreatureSay(mobId, "Barrier Broken", TALKTYPE_MONSTER_SAY)
				return false
				end
			end
	end
return false
end

function doMechAttack(target, value)
    if isPlayer(target) then
        local maxMana = getCreatureMaxMana(target)
        local maxHealth = getCreatureMaxHealth(target)
		local mana = getCreatureMana(target)
        if gotPlayerManaShield(target) and mana > 0 then
            local manaToRemove = maxMana * (value / 100)
			if mana > manaToRemove then
				doCreatureAddMana(target, -manaToRemove)
			else
				local removefromHP = manaToRemove -mana
				doCreatureAddMana(target, -mana)
				doCreatureAddHealth(target, -removefromHP)
			end
        else
            local healthToRemove = maxHealth * (value / 100)
            doCreatureAddHealth(target, -healthToRemove)
        end
    end
end

function isBadTileMech(tile)
    return (tile == nil or getTileInfo(tile).protection)
   
end

function onStatsChange(cid, attacker, type, combat, value)

     local monster = config.monsterMechanics[getCreatureName(cid):lower()]
	 if isPlayer(cid) or not monster or getCreatureMaster(cid) then
         return true
     end
	 local chanc = math.random(1,1000)
	if protectionChecker(cid) then
		if isCreature(cid) then
		doSendMagicEffect(getCreaturePosition(cid), config.mechanicsTypes[2].effect)
		doCreatureSay(cid, "".. (102 - protectionMechanics[cid]) .."% Barrier Durability", TALKTYPE_MONSTER_SAY)
		return false
		end
	end
	 if chanc > config.chance then
         return true
	end
				local random = monster[math.random(1,#monster)]
					if config.mechanicsTypes[random].name == "avalanche" then
						local i = 1
						while config.mechanicsTypes[1].count > i do
							i = i + 1
							if isCreature(cid) then
							local crPos = getCreaturePosition(cid)
							local fromPosX = crPos.x - config.mechanicsTypes[1].radiusX
							local fromPosY = crPos.y - config.mechanicsTypes[1].radiusY
							local toPosX = crPos.x + config.mechanicsTypes[1].radiusX
							local toPosY = crPos.y + config.mechanicsTypes[1].radiusY
							local randomize = math.random(1,2)
							local randPosX = math.random(fromPosX, toPosX)
							local randPosY = math.random(fromPosY, toPosY)
							local pos = {x = randPosX, y = randPosY, z = crPos.z, stackpos = 0}
							local finder = 1
							while finder < 50 do
								if isBadTileMech(pos) then
									finder = finder + 1
									randPosX = math.random(fromPosX, toPosX)
									randPosY = math.random(fromPosY, toPosY)
									pos = {x = randPosX,y = randPosY, z = crPos.z, stackpos = 0}
								else
									break
								end
							end
							if finder < 50 then
								if randomize == 1 then
									doSendDistanceShoot(crPos, pos, config.mechanicsTypes[1].distanceEffect[1])
									doSendMagicEffect(pos, config.mechanicsTypes[1].warningId[1])
									else
										doSendDistanceShoot(crPos, pos, config.mechanicsTypes[1].distanceEffect[1])
										doSendMagicEffect(pos, config.mechanicsTypes[1].warningId[2])
								end
							end
							addEvent(function(cid, pos, randomize)
								local tempPos = {x = pos.x, y = pos.y, z = pos.z, stackpos = 253}
								local target = getThingFromPosition(tempPos)
								target = target.uid
								local creature = isCreature(cid)
								if creature then
									doSendDistanceShoot(getCreaturePosition(cid), pos, config.mechanicsTypes[1].distanceEffect[2])
									doSendMagicEffect(pos,config.mechanicsTypes[1].effect)
									if isPlayer(target) then
										if randomize == 1 then
											doMechAttack(target, 50)
											else
											doMechAttack(target, 25)
										end
									end
								end
							end, 3000, cid, pos, randomize)
							end
						end
					elseif config.mechanicsTypes[random].name == "barrier" then
						if isCreature(cid) then
							inToProtectionMech(cid)
							doCreatureSay(cid, "Barrier Of Souls", TALKTYPE_MONSTER_SAY)
							doSendMagicEffect(getCreaturePosition(cid), 201)
						end
					elseif config.mechanicsTypes[random].name == "ultimate" then
						local poses = {}
						local j = 1
						while config.mechanicsTypes[3].count > j do
							j = j + 1
							if isCreature(cid) then
							local creaturePos = getCreaturePosition(cid)
							local fromPosX1 = creaturePos.x - config.mechanicsTypes[3].radiusX
							local fromPosY1 = creaturePos.y - config.mechanicsTypes[3].radiusY
							local toPosX1 = creaturePos.x + config.mechanicsTypes[3].radiusX
							local toPosY1 = creaturePos.y + config.mechanicsTypes[3].radiusY
							local randPosX1 = math.random(fromPosX1, toPosX1)
							local randPosY1 = math.random(fromPosY1, toPosY1)
							local pos1 = {x =randPosX1,y = randPosY1,z = creaturePos.z}

							local tile = getTileInfo(pos1)
							local finder = 1
							while finder < 50 do
								if isBadTileMech(pos1) then
							finder = finder + 1 				
									randPosX1 = math.random(fromPosX1, toPosX1)
									randPosY1 = math.random(fromPosY1, toPosY1)
									pos1 = {x =randPosX1,y = randPosY1,z = creaturePos.z}
								else
									break
								end
							end
							if finder < 50 then
								doSendDistanceShoot(creaturePos, pos1, config.mechanicsTypes[3].distanceEffect[1])
								doSendMagicEffect(pos1, config.mechanicsTypes[3].warningId)
								table.insert(poses, pos1)
							end
							end
						end
							addEvent(function(cid, poses)
							local creature = isCreature(cid)
								if creature then
										local specs = getSpectators(getCreaturePosition(cid), false, 7, 5, false)
										for k = 1, #specs do
											if specs[k] then
												local flag = 0
												for jk = 1, #poses do
													if (getCreaturePosition(specs[k]).x == poses[jk].x and getCreaturePosition(specs[k]).y == poses[jk].y and getCreaturePosition(specs[k]).z == poses[jk].z) or getTilePzInfo(getCreaturePosition(specs[k])) then
														flag = 1
													end
												end
												if flag == 0 then
													doSendDistanceShoot(getCreaturePosition(cid), getCreaturePosition(specs[k]), config.mechanicsTypes[3].distanceEffect[2])
													doSendMagicEffect(getCreaturePosition(specs[k]), config.mechanicsTypes[3].effect)
													doMechAttack(specs[k], 30)
												end
											end
										end
									end
								end, 3000, cid, poses)
						elseif config.mechanicsTypes[random].name == "tears" then
						local s = 0
						while config.mechanicsTypes[4].count > s do
							s = s + 1
							delay = delay + mainDelay
							addEvent(function(creature)
							local creature = isCreature(creature)
							local loop = 0
								while config.mechanicsTypes[4].counthits >= loop do
								loop = loop + 1
                   					 if creature then
							local creaturePos2 = getCreaturePosition(cid)
							local fromPosX2 = creaturePos2.x - config.mechanicsTypes[4].radiusX
							local fromPosY2 = creaturePos2.y - config.mechanicsTypes[4].radiusY
							local toPosX2 = creaturePos2.x + config.mechanicsTypes[4].radiusX
							local toPosY2 = creaturePos2.y + config.mechanicsTypes[4].radiusY
							local randPosX2 = math.random(fromPosX2, toPosX2)
							local randPosY2 = math.random(fromPosY2, toPosY2)
							local pos2 = {x = randPosX2, y = randPosY2, z = creaturePos2.z}
							local finder = 1
							while finder < 50 do
								if isBadTileMech(pos2) then
								finder = finder + 1										
									randPosX2 = math.random(fromPosX2, toPosX2)
									randPosY2 = math.random(fromPosY2, toPosY2)
									pos2 = {x = randPosX2, y = randPosY2, z = creaturePos2.z}
								else
									break
								end
							end
							if finder < 50 then
								local pos44 = {x= fromPosX2,y= fromPosY2,z= creaturePos2.z}
								doSendDistanceShoot(creaturePos2, pos2, config.mechanicsTypes[4].distanceEffect[1])
								doSendMagicEffect(pos2, config.mechanicsTypes[4].warningId)
								addEvent(function(cid, position, pos44)
								local tempPos = {x = position.x, y = position.y, z = position.z, stackpos = 253}
								local target = getThingFromPosition(tempPos)
								target = target.uid
								local creature = isCreature(cid)
												doSendDistanceShoot({x = pos44.x, y = pos44.y, z = pos44.z}, position, config.mechanicsTypes[4].d2[math.random(1,#config.mechanicsTypes[4].d2)])
										if target and creature then
											if isPlayer(target) then
												doSendMagicEffect(getCreaturePosition(target), config.mechanicsTypes[4].effect)
												doMechAttack(target, 15)
											end
										end
									end, 3000, cid, pos2, pos44)
									end
								end
							end
							end, delay, cid)
						end
					end
return true
end
			

