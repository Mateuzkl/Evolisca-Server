local function doImbaEffects(round)
	local specs = getSpectators({x = 905, y = 1221, z = 8}, 7, 7, false)
	if(specs and #specs > 0 and (round % 2 == 0)) then
		local text = {"Run!", "Danger!", "He is back!", "Beware!", "He is coming!", "LORD COMING!", "NOOO!", "PAIN!", "SCREAAM!", "Please, no!"}
		local who = specs[math.random(1,#specs)]
		if(who and isCreature(who)) then
			doCreatureSay(who, text[math.random(1,#text)], TALKTYPE_SAY)
			doSendMagicEffect(thingPos(who), CONST_ME_MAGIC_RED)
		end
	end
	
	if(round >= 1 and round <= 40) then
		doSendDistanceShoot({x = 902, y = 1219, z = 8}, {x = 908, y = 1219, z = 8}, 111)
		doSendDistanceShoot({x = 908, y = 1219, z = 8}, {x = 908, y = 1223, z = 8}, 111)
		doSendDistanceShoot({x = 908, y = 1223, z = 8}, {x = 902, y = 1223, z = 8}, 111)
		doSendDistanceShoot({x = 902, y = 1223, z = 8}, {x = 902, y = 1219, z = 8}, 111)
		addEvent(doImbaEffects, 500, round + 1)	
	else -- last one
		doSendDistanceShoot({x = 902, y = 1219, z = 8}, {x = 905, y = 1221, z = 8}, 112)
		doSendDistanceShoot({x = 902, y = 1223, z = 8}, {x = 905, y = 1221, z = 8}, 112)
		doSendDistanceShoot({x = 908, y = 1219, z = 8}, {x = 905, y = 1221, z = 8}, 112)
		doSendDistanceShoot({x = 908, y = 1223, z = 8}, {x = 905, y = 1221, z = 8}, 112)
		doSendMagicEffect({x = 905, y = 1221, z = 8}, CONST_ME_MAGIC_RED)
		local boss = doCreateMonster("Dead Lord", {x = 905, y = 1221, z = 8}, false, true, true)
		registerCreatureEvent(boss, "lost_temple")
	end
	return true
end

function onAddItem(moveitem, tileitem, position, cid)
	if(moveitem.itemid == 30826) then --placed sheep on the altar
		local basins = {{x = 900, y = 1228, z = 8}, {x = 909, y = 1228, z = 8}}
		local pass = true
		for _, pos in ipairs(basins) do
			pos.stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE
			local blood = getThingfromPos(pos)
			if(not blood or blood.itemid ~= 40828) then
				pass = false
			end
		end

		if(pass) then
			for _, pos in ipairs(basins) do
				pos.stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE
				local blood = getThingfromPos(pos)
				if(blood and blood.itemid == 40828) then
					doRemoveItem(blood.uid, 1)
					doSendMagicEffect(pos, MAGIC_EFFECT_REDMAGIC)
				end
			end
			doRemoveItem(moveitem.uid, 1)
			--launch summoning
			doImbaEffects(1)
		else
			return doSendMagicEffect(position, CONST_ME_POFF)
		end

		return true
	end

	doSendMagicEffect(position, CONST_ME_POFF)
	return true
end
