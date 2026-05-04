local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ICEDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_ICEATTACK)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_SMALLICE)

function onCastSpell(cid, var)
	local player = variantToNumber(var)
	if(isPlayer(player)) then
		doCombat(cid, combat, var)
		doTeleportThing(player, {x=math.random(996,1005), y=math.random(998,1004), z=7}, false)
		doCreatureSetStorage(player, PlayerStorageKeys.players_in_event, 0)
		---
		local count = getStorage(GlobalStorageKeys.how_many_players_in_event) - 1
		doSetStorage(GlobalStorageKeys.how_many_players_in_event, count)
		if(count <= 1) then -- stop event
			local players = {}
			local ppls_online = getPlayersOnline()
			for _, pid in ipairs(ppls_online) do
				if getCreatureStorage(pid, PlayerStorageKeys.players_in_event) == 1 then
					table.insert(players, pid)
				end
			end
			
			if count == 1 then
				local winner = players[1]
				if(not isPlayer(winner)) then
					print(">>>>>>OMG NOT PLAYER !!!! BIG FOOT!")
					doSetStorage(GlobalStorageKeys.event_will_start_or_no, 0)
					return true
				end
				doTeleportToTemple(winner)
				doPlayerAddItem(winner, 40868, 6) -- 6 event tokens
				local chance = math.random(1,100)
				if(not canPlayerRideMount(winner, 168)) then		
			    if(chance < 5) then
				doPlayerAddMount(winner, 168)
				doGratz(winner)
				addAttributePoint(winner)
				addAttributePoint(winner)
				addAttributePoint(winner)
				doPlayerSendTextMessage(winner, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Savanna Ostrich mount!")
			  end
            end  
            if(not canPlayerWearOutfitId(winner,22, 3)) then		
			    if(chance < 5) then
				doGratz(winner)
				doPlayerAddItem(winner, 10127, 1)
				doPlayerSendTextMessage(winner, MESSAGE_INFO_DESCR, "Congratulations! You have get golden warrior trophy!")
			  end
            end
            if(chance < 5) then
            	doGratz(winner)
				addAttributePoint(winner)
				doPlayerSendTextMessage(winner, MESSAGE_INFO_DESCR, "Congratulations! You have win 1 talent point!")
			end
		--[[	if getPlayerLevel(winner) >= 1000 and getPlayerLevel(winner) < 2000 then
                doPlayerAddLevel(winner, 5)
            elseif getPlayerLevel(winner) >= 2000 and getPlayerLevel(winner) < 3000 then
                doPlayerAddLevel(winner, 3)
            elseif getPlayerLevel(winner) >= 3000 then
                doPlayerAddLevel(winner, 1)
            end]]
            

				doCreatureSetStorage(winner, PlayerStorageKeys.players_win_event, getCreatureStorage(winner, PlayerStorageKeys.players_win_event)+1)
				doCreatureSetStorage(winner, PlayerStorageKeys.players_in_event, 0)
				doBroadcastMessage("Congratulations to "..getCreatureName(winner).." for being the last survival in the Big Foot Event, he won the event and won 6 event tokens.")
			else  -- <=0
				doBroadcastMessage("Big Foot event was finished without winner. Come back next time.")	
			end
			
			doSetStorage(GlobalStorageKeys.event_will_start_or_no, 0) -- event stop
			return true
		end
	end	
	
	return true
end
