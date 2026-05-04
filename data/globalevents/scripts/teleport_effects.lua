local config = {
	{
		text = "Hunting", 
		pos = {x = 999, y = 996, z = 7}
	},
	{
		text = "Daily", 
		pos = {x = 997, y = 996, z = 7}
	},
	{
		text = "Daily Quest", 
		pos = {x = 16823, y = 16733, z = 7}
	},
	{
		text = "Soon", 
		pos = {x = 16830, y = 16727, z = 7}
	},
	{
		text = "Temple", 
		pos = {x = 16815, y = 16721, z = 7}
	},
	{
		text = "Quests", 
		pos = {x = 1001, y = 996, z = 7}
	},	
	{
		text = "Training", 
		pos =  {x = 1003, y = 996, z = 7}
	},
	{
		text = "Check Point", 
		pos =  {x = 1011, y = 1000, z = 6}
	},
	{
		text = "Sell Flam", 
		pos =  {x = 1003, y = 995, z = 6}
	},
	
	effects = { 
		400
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
	for i = 1, #config do
		doSendMagicEffect(config[i].pos, config.effects[math.random(1, #config.effects)])
		doSendAnimatedText(config[i].pos, config[i].text, config.colors[math.random(1, #config.colors)])
	end
	return true
end
