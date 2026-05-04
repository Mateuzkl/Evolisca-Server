local names = {"nerubian", "spirit of purity", "walker", "cinnamon ibex", "lacewing moth", "winterstride", "pyro sludge", "cunning hyaena"}
function onKill(cid, target, damage, flags, war)
	if(not isPlayer(cid))then
		return true
	end

	--[[if(getTileInfo(thingPos(cid)).nologout) then
		return true
	end


	if(getTileInfo(thingPos(cid)).optional) then
		return true
	end--]]

	local flag = false
	local name = string.lower(getCreatureName(target))
	for i = 1, #names do
		if name == names[i] then
			flag = true
		end
	end
	if flag == false then
		return true
	end
	local amount = getCreatureStorage(cid, name)	
	if(not amount or amount == nil or amount == -1) then
		amount = 0
	end
	
	----some events
	if(name == "nerubian") then --taming
		if(not canPlayerRideMount(cid, 42)) then		
			local chance = math.random(1,1000)
			if(chance == 1) then --tamed mount
				doPlayerAddMount(cid, 42)
				doGratz(cid)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked shock head mount!")
			end
end
end

	if(name == "spirit of purity") then --taming
		if(not canPlayerRideMount(cid, 189)) then		
			local chance = math.random(1,1000)
			if(chance == 1) then --tamed mount
				doPlayerAddMount(cid, 189)
				doGratz(cid)
				addAttributePoint(cid)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Spirit of Purity mount!")
			end
end
end

	if(name == "lacewing moth") then --taming
		if(not canPlayerRideMount(cid, 130)) then		
			local chance = math.random(1,1000)
			if(chance == 1) then --tamed mount
				doPlayerAddMount(cid, 130)
				doGratz(cid)
				addAttributePoint(cid)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Lacewing Moth mount!")
			end
end
end


if(name == "walker") then --taming
		if(not canPlayerRideMount(cid, 43)) then		
			local chance = math.random(1,90)
				doPlayerAddMount(cid, 43)
				doGratz(cid)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Walker mount!")
			end
      end

if(name == "cinnamon ibex") then --taming
		if(not canPlayerRideMount(cid, 199)) then		
			local chance = math.random(1,90)
				doPlayerAddMount(cid, 199)
				doGratz(cid)
				addAttributePoint(cid)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Cinnamon Ibex mount!")
			end
      end
      
if(name == "winterstride") then --taming
		if(not canPlayerRideMount(cid, 187)) then		
			local chance = math.random(1,1000)
			if(chance == 1) then --tamed mount
				doPlayerAddMount(cid, 187)
				doGratz(cid)
				addAttributePoint(cid)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Winterstride mount!")
			end
      end
    end

if(name == "pyro sludge") then --taming
		if(not canPlayerRideMount(cid, 155)) then		
				doPlayerAddMount(cid, 155)
				doGratz(cid)
				addAttributePoint(cid)
				doTeleportThing(cid, {x = 161, y = 607, z = 12}, false)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Zaoan Badger mount!")
      end
  end

if(name == "cunning hyaena") then --taming
		if(not canPlayerRideMount(cid, 172)) then		
			local chance = math.random(1,100000)
			if(chance == 10) then --tamed mount
				doPlayerAddMount(cid, 172)
				doGratz(cid)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Cunning Hyaena mount!")
			end
end
end

if(name == "sea serpent") then --taming
		if(not canPlayerRideMount(cid, 7)) then		
			local chance = math.random(1,100000)
			if(chance == 5) then --tamed mount
				doTeleportThing(cid, {x = 965, y = 638, z = 5}, false)
			end
end
end
	return true
end
