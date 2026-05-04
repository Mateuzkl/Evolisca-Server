config = {
	effects = { 
		206,
		216,
		217,
		218,
		219,
		220,
		221,
	},
	colors = {
	TEXTCOLOR_WHITE,
	TEXTCOLOR_ORANGE, 
	TEXTCOLOR_GREEN, 
	TEXTCOLOR_RED, 
	TEXTCOLOR_YELLOW, 
	TEXTCOLOR_PINK, 
	TEXTCOLOR_PURPLE, 
	TEXTCOLOR_BLUE
	}
}

function onThink(cid, interval, lastExecution)
 for _, pid in ipairs(getPlayersOnline()) do
		if getTopLevel() == getPlayerGUID(pid) then
			doSendMagicEffect(getCreaturePosition(pid), config.effects[math.random(1,#config.effects)])
			doSendAnimatedText(getCreaturePosition(pid), "Top Level", config.colors[math.random(1, #config.colors)])
		end

		if getTopBoss() == getPlayerGUID(pid) then
			doSendMagicEffect(getCreaturePosition(pid), config.effects[math.random(1,#config.effects)])
			doSendAnimatedText(getCreaturePosition(pid), "Bosses Master", config.colors[math.random(1, #config.colors)])
		end

		if getTopDungeon() == getPlayerGUID(pid) then
			doSendMagicEffect(getCreaturePosition(pid), config.effects[math.random(1,#config.effects)])
			doSendAnimatedText(getCreaturePosition(pid), "Dungeons Master", config.colors[math.random(1, #config.colors)])
		end

		if getTopPvp() == getPlayerGUID(pid) then
			doSendMagicEffect(getCreaturePosition(pid), config.effects[math.random(1,#config.effects)])
			doSendAnimatedText(getCreaturePosition(pid), "PVP Master", config.colors[math.random(1, #config.colors)])
		end
		
	end
	return true
end
