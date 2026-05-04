local config = {
	{
		pos = {x = 485, y = 1142, z = 7}	-- orc
	},
	{ 
		pos = {x = 602, y = 880, z = 8}	-- dragon
	},
	{
		pos = {x = 701, y = 1251, z = 6}	-- bog raider
	},
	{
		pos = {x = 1115, y = 1266, z = 7}	-- wialing widow
	},
	{
		pos = {x = 1066, y = 671, z =12}	-- hero
	},	
	{
		pos =  {x = 1182, y = 782, z = 9}	-- hydra
	},
	{
		pos = {x = 1520, y = 890, z = 7}	-- necro
	},
	{
		pos = {x = 1115, y = 857, z = 7}	-- serpent spawn
	},
	{
		pos = {x = 870, y = 501, z = 5}	-- fury
	},
	{
		pos = {x = 735, y = 266, z = 8}	-- warlock
	},
	{
		pos = {x = 1973, y = 1031, z = 9}	-- banshee
	},
	{
		pos = {x = 1153, y = 354, z = 6}	-- draken
	},
	{
		pos = {x = 192, y = 1257, z = 6}	-- pairt island
	},
	{
		pos = {x = 1041, y = 475, z = 8}	-- undead dragon
	},
	{
		pos = {x = 1521, y = 455, z = 6}	-- behemothe
	},
	{
		pos = {x = 259, y = 580, z = 13}	-- lizard quest
	},
	{
		pos = {x = 1828, y = 393, z = 13}	-- grim quest
	},
	{
		pos = {x = 2556, y = 817, z = 4}	-- lich
	},
	{
		pos = {x = 1805, y = 1258, z = 7}	-- hellfire fighter
	},
	{
		pos = {x = 2373, y = 873, z = 6}	-- Dark lord
	},
	{
		pos = {x = 2129, y = 883, z = 4}	-- 2st spitter island
	},
	{
		pos = {x = 1369, y = 847, z = 12}	-- hideous fungus
	},
	{
		pos = {x = 624, y = 1022, z = 10}	-- servant
	},
	{
		pos = {x = 1637, y = 777, z = 7}	-- Plaguesmith
	},
	{
		pos = {x = 1811, y = 668, z = 7}	-- elite spider
	},
	{
		pos = {x = 1925, y = 544, z = 7}	-- Vexclaw
	},
	{
		pos = {x = 2195, y = 442, z = 7}	-- Defiler 
	},
	{
		pos = {x = 1826, y = 120, z = 7}	-- demon
	},
	{
		pos = {x = 2355, y = 188, z = 7}	-- dark sorc
	},
	{
		pos = {x = 2548, y = 403, z = 10}	-- roushmaal island
	},
	{
		pos = {x = 2126, y = 675, z = 7}	-- Azura island
	}
}

function onThink(cid, interval, lastExecution)
	local function sendDisEffects()
		for i = 1, #config do
			local pos = config[i].pos
			local pos1 = {x = pos.x - 1, y = pos.y , z = pos.z}
			local pos2 = {x = pos.x, y = pos.y - 1, z = pos.z}
			local pos3 = {x = pos.x + 1, y = pos.y, z = pos.z}
			local pos4 = {x = pos.x, y = pos.y + 1, z = pos.z}
			doSendDistanceShoot(pos1, pos2, 18)
			doSendDistanceShoot(pos2, pos3, 18)
			doSendDistanceShoot(pos3, pos4, 18)
			doSendDistanceShoot(pos4, pos1, 18)
			local effectPositions = {
				{x = pos.x, y = pos.y - 1, z = pos.z},
				{x = pos.x, y = pos.y + 1, z = pos.z},
				{x = pos.x - 1, y = pos.y, z = pos.z},
				{x = pos.x + 1, y = pos.y, z = pos.z},
				{x = pos.x - 1, y = pos.y - 1, z = pos.z},
				{x = pos.x + 1, y = pos.y - 1, z = pos.z},
				{x = pos.x + 1, y = pos.y + 1, z = pos.z},
				{x = pos.x - 1, y = pos.y + 1, z = pos.z}
			}
			for _, ePos in ipairs(effectPositions) do
				doSendDistanceShoot(ePos, pos, 37)
			end
		end
	end
	sendDisEffects()
	addEvent(sendDisEffects, 200)
	addEvent(sendDisEffects, 400)
	return true
end
