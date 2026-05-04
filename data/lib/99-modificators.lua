MOD_DEFENSE = 1
MOD_ATTACK = 2
MOD_HEALING = 3

MOD_DEFENSE_STORAGE = "MOD_DEF"
MOD_ATTACK_STORAGE = "MOD_ATK"
MOD_HEALING_STORAGE = "MOD_HEAL"

G_MODS_QUESTS = {
	[15145] = 2,--cyclops quest	
	[5007] = 4, --young dragons
	[5219] = 4, --lizard chosen
	[15159] = 3, --zombies
	[15160] = 3, --taurens
	[15198] = 3, --frost maidens
	[5260] = 3, --dworcs
	[15236] = 3, --wyrms
	[15274] = 3, --arctic
	[15289] = 3, --lvl 250 arena
	[15286] = 6, --ancient scarab
	["warGolems"] = 8,
	[15298] = 3 --roc
}

function getModValue(storage) --used only for cyclops and lizard chosen, rest are set manually, so incase of changing, make sure you fixing =d
	return G_MODS_QUESTS[storage]
end

function getRestattingTime(cid)
	local ret = 0
	local tmp = exhaustion.get(cid, 15284)
	if(tmp and tmp > 0) then
		ret = tmp
	end

	return ret
end

function getRestatPoints(cid)
	local ret = 0
	for storage, value in pairs(G_MODS_QUESTS) do
		if(getCreatureStorage(cid, storage, true) > 0) then
			ret = ret + value
		end
	end
	return ret
end

function getRestatCost(cid)
	local cost = getRestatPoints(cid)
	if(cost <= 10) then
		cost = 1
	elseif(cost > 10 and cost <= 20) then
		cost = 2
	elseif(cost > 20 and cost <= 30) then
		cost = 3
	elseif(cost > 30 and cost <= 40) then
		cost = 4
	else
		cost = 5
	end
	return cost
end

function doPlayerChangePermaMod(cid, mod_type, mod_value)
	if(mod_type == MOD_DEFENSE) then
		local now = getCreatureStorage(cid, MOD_DEFENSE_STORAGE, true)
		doCreatureSetStorage(cid, MOD_DEFENSE_STORAGE, now + mod_value)
	elseif(mod_type == MOD_ATTACK) then
		local now = getCreatureStorage(cid, MOD_ATTACK_STORAGE, true)
		doCreatureSetStorage(cid, MOD_ATTACK_STORAGE, now + mod_value)
	elseif(mod_type == MOD_HEALING) then
		local now = getCreatureStorage(cid, MOD_HEALING_STORAGE, true)
		doCreatureSetStorage(cid, MOD_HEALING_STORAGE, now + mod_value)
	end

	return true
end

function doParsePlayerMods(cid)
	local first = getCreatureStorage(cid, MOD_DEFENSE_STORAGE, true)
	if(first ~= 0) then
		doPlayerChangeMod(cid, MOD_DEFENSE, first)
	end	
	local second = getCreatureStorage(cid, MOD_ATTACK_STORAGE, true)
	if(second ~= 0) then
		doPlayerChangeMod(cid, MOD_ATTACK, second)
	end

	local third = getCreatureStorage(cid, MOD_HEALING_STORAGE, true)
	if(third ~= 0) then
		doPlayerChangeMod(cid, MOD_HEALING, third)
	end
	return true
end

function doUseAttackingRestat(cid)
	local defense_storage = getCreatureStorage(cid, MOD_DEFENSE_STORAGE, true)
	local attacking_storage = getCreatureStorage(cid, MOD_ATTACK_STORAGE, true)
	if(defense_storage > 0) then
		doCreatureSetStorage(cid, MOD_DEFENSE_STORAGE, defense_storage - 1)
		local attack = getCreatureStorage(cid, MOD_ATTACK_STORAGE, true)
		doCreatureSetStorage(cid, MOD_ATTACK_STORAGE, attack + 1)
		doPlayerChangeMod(cid, MOD_DEFENSE, -1)
		doPlayerChangeMod(cid, MOD_ATTACK, 1)
		doSendAnimatedText(thingPos(cid), "+1", COLOR_RED, cid)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have changed one defensive point into attacking.")			
	else
		doPlayerSendCancel(cid, "You have not enough defense points.")
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end

	return true
end

function doUseDefensiveRestat(cid)
	local attacking_storage = getCreatureStorage(cid, MOD_ATTACK_STORAGE, true)
	if(attacking_storage > 0) then
		doCreatureSetStorage(cid, MOD_ATTACK_STORAGE, attacking_storage - 1)
		local defense = getCreatureStorage(cid, MOD_DEFENSE_STORAGE, true)
		doCreatureSetStorage(cid, MOD_DEFENSE_STORAGE, defense + 1)
		doPlayerChangeMod(cid, MOD_DEFENSE, 1)
		doPlayerChangeMod(cid, MOD_ATTACK, -1)
		doSendAnimatedText(thingPos(cid), "+1", COLOR_BLUE, cid)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have changed one attacking point into defensive.")			
	else
		doPlayerSendCancel(cid, "You have not enough attack points.")
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end

	return true
end
