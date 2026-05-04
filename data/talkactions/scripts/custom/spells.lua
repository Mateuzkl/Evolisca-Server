function onSay(cid, words, param, channel)
	if(exhaustion.check(cid, 17011)) then
		doPlayerSendCancel(cid, 'Sorry, you can\'t use talkactions so fast.')
		return true
	end
	exhaustion.set(cid, 17011, 4)
	
	local others = {} 
	local single = {}
	local aoe = {}
	local heal = {} 	 
	local special = {}
	local party = {}
	local speed = {}
	--SPELLCLASSES, 0-monsters spells, 1-common spells, 2-single strike spells, 3-aoe spells, 4-healing spells, 5-special, 6 - party
	local next_single = {}
	local next_aoe = {}
	local next_heal = {}
	local next_party = {}
	
	for i = 0, getPlayerInstantSpellCount(cid) - 1 do
		local spell = getPlayerInstantSpellInfo(cid, i)
		if(spell.spellclass >= 1) then
			if(spell.manapercent > 0) then
				spell.mana = spell.manapercent .. "%"
			end
			if(getPlayerLevel(cid) >= spell.level) then
				if(spell.spellclass == 2) then
					table.insert(single, spell)
				elseif(spell.spellclass == 3) then
					table.insert(aoe, spell)
				elseif(spell.spellclass == 4) then
					table.insert(heal, spell)
				elseif(spell.spellclass == 5) then
					table.insert(special, spell)
				elseif(spell.spellclass == 6) then
					table.insert(party, spell)
				elseif(spell.spellclass == 7) then
					table.insert(speed, spell)
				else
					table.insert(others, spell)
				end
			else
				if(spell.spellclass == 2) then
					table.insert(next_single, spell.level)
				elseif(spell.spellclass == 3) then
					table.insert(next_aoe, spell.level)
				elseif(spell.spellclass == 4) then
					table.insert(next_heal, spell.level)
				elseif(spell.spellclass == 6) then
					table.insert(next_party, spell.level)
				end
			end
		end
	end

	local real_next_single = 0
	local real_next_aoe = 0
	local real_next_heal = 0
	local real_next_party = 0
	
	if(#next_single > 0) then
		table.sort(next_single, function(a, b) return a < b end)
		real_next_single = next_single[1]
	end
	if(#next_aoe > 0) then
		table.sort(next_aoe, function(a, b) return a < b end)
		real_next_aoe = next_aoe[1]
	end
	if(#next_heal > 0) then
		table.sort(next_heal, function(a, b) return a < b end)
		real_next_heal = next_heal[1]
	end
	if(#next_party > 0) then
		table.sort(next_party, function(a, b) return a < b end)
		real_next_party = next_party[1]
	end
	

	
	--sorting
	if(#single > 0) then
		table.sort(single, function(a, b) return a.level > b.level end)
	end
	if(#aoe > 0) then
		table.sort(aoe, function(a, b) return a.level > b.level end)
	end
	if(#heal > 0) then
		table.sort(heal, function(a, b) return a.level > b.level end)
	end
	if(#others > 0) then
		table.sort(others, function(a, b) return a.level > b.level end)
	end
	if(#special > 0) then
		table.sort(special, function(a, b) return a.level > b.level end)
	end
	if(#party > 0) then
		table.sort(party, function(a, b) return a.level > b.level end)
	end
	if(#speed > 0) then
		table.sort(speed, function(a, b) return a.level > b.level end)
	end
	
	local text = ""
	local empty = true
	
	if(#single > 0) then
		empty = false
		text = text .."----------------------------------------------\n"
		if(real_next_single > 0) then
			text = text .."  Strike spells(next one at level "..real_next_single.."): \n"		
		else
			text = text .."                       Strike spells: \n"	
		end
		text = text .."----------------------------------------------\n" 
		for i = 1, #single do	
			text = text .. "" .. single[i].words .. " - " .. single[i].name .. " : " .. single[i].mana .. "\n"
			if(single[i].descr ~= "") then
				text = text .. "("..single[i].descr..") \n\n"
			else
				text = text .. "\n"
			end
		end
	end
	if(#aoe > 0) then
		empty = false
		text = text .."----------------------------------------------\n" 
		if(real_next_aoe > 0) then
			text = text .."  AOE spells(next one at level "..real_next_aoe.."): \n"
		else
			text = text .."                       AOE spells: \n"
		end
		text = text .."----------------------------------------------\n" 
		for i = 1, #aoe do	
			text = text .. "" .. aoe[i].words .. " - " .. aoe[i].name .. " : " .. aoe[i].mana .. "\n"
			if(aoe[i].descr ~= "") then
				text = text .. "("..aoe[i].descr..") \n\n"
			else
				text = text .. "\n"
			end
		end
	end
		if(#party > 0) then
		empty = false
		text = text .."----------------------------------------------\n" 
		if(real_next_party > 0) then
			text = text .."  party spells(next one at level "..real_next_party.."): \n"
		else
			text = text .."                       party spells: \n"
		end
		text = text .."----------------------------------------------\n" 
		for i = 1, #party do	
			text = text .. "" .. party[i].words .. " - " .. party[i].name .. " : " .. party[i].mana .. "\n"
			if(party[i].descr ~= "") then
				text = text .. "("..party[i].descr..") \n\n"
			else
				text = text .. "\n"
			end
		end
	end
	if(#special > 0) then
		empty = false
		text = text .."-----------------------------------------------\n" 
		text = text .."                       Buffs spells: \n"		
		text = text .."-----------------------------------------------\n" 
		for i = 1, #special do	
			text = text .. "" .. special[i].words .. " - " .. special[i].name .. " : " .. special[i].mana .. "\n"
			if(special[i].descr ~= "") then
				text = text .. "("..special[i].descr..") \n\n"
			else
				text = text .. "\n"	
			end
		end
	end
	if(#heal > 0) then
		empty = false
		text = text .."----------------------------------------------\n"
		if(real_next_heal > 0) then
			text = text .."  Healing spells(next one at level "..real_next_heal.."): \n"		
		else
			text = text .."                       Healing spells: \n"
		end
		text = text .."----------------------------------------------\n" 
		for i = 1, #heal do	
			text = text .. "" .. heal[i].words .. " - " .. heal[i].name .. " : " .. heal[i].mana .. "\n"
		end
	end
		if(#speed > 0) then
		empty = false
		text = text .."----------------------------------------------\n" 
		text = text .."                       Speed spells: \n"		
		text = text .."----------------------------------------------\n" 
		for i = 1, #speed do	
			text = text .. "" .. speed[i].words .. " - " .. speed[i].name .. " : " .. speed[i].mana .. "\n"
		end
	end
	if(#others > 0) then
		empty = false
		text = text .."----------------------------------------------\n" 
		text = text .."                       Common spells: \n"		
		text = text .."----------------------------------------------\n" 
		for i = 1, #others do	
			text = text .. "" .. others[i].words .. " - " .. others[i].name .. " : " .. others[i].mana .. "\n"
		end
	end
	text = text .."\n"
	
	if(empty) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "There are no main spells yet, get your first levels.")
	else
		doShowTextDialog(cid, 8900, text)
	end
	return true
end
