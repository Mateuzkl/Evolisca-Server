local ROOM_AREA = {
	fromX = 2160, toX = 2207,
	fromY = 2557, toY = 2589,
	z = 5
}

local CHECK_ITEM_ID = 35083
local ITEM_POSITIONS = {
	{x = 2171, y = 2559, z = 5},
	{x = 2192, y = 2562, z = 5},
	{x = 2187, y = 2585, z = 5},
	{x = 2169, y = 2583, z = 5}
}

local BOSS_NAME = "Hellmane"
local BOSS_SPAWN_POS = {x = 2182, y = 2569, z = 5}
local BOSS_SPAWNED_STORAGE = 17568

function isRoomEmpty()
	for x = ROOM_AREA.fromX, ROOM_AREA.toX do
		for y = ROOM_AREA.fromY, ROOM_AREA.toY do
			local pos = {x = x, y = y, z = ROOM_AREA.z}
			local cid = getTopCreature(pos).uid
			if cid > 0 and isMonster(cid) then
				return false
			end
		end
	end
	return true
end

function hasAllRequiredItems()
	for _, pos in ipairs(ITEM_POSITIONS) do
		local item = getTileItemById(pos, CHECK_ITEM_ID)
		if not item or item.uid <= 0 then
			return false
		end
	end
	return true
end

local function sendEpicSummonEffects()
	-- Holy + energy shoot from items
	for _, pos in ipairs(ITEM_POSITIONS) do
		doSendMagicEffect(pos, CONST_ME_HOLYAREA)
		doSendDistanceShoot(pos, BOSS_SPAWN_POS, CONST_ANI_ENERGY)
	end

	-- Room chaos
	for i = 1, 30 do
		addEvent(function()
			local randPos = {
				x = math.random(ROOM_AREA.fromX, ROOM_AREA.toX),
				y = math.random(ROOM_AREA.fromY, ROOM_AREA.toY),
				z = ROOM_AREA.z
			}
			local effects = {
				CONST_ME_SMOKE, CONST_ME_ENERGYHIT, CONST_ME_POFF,
				CONST_ME_FIREWORK_RED, CONST_ME_MAGIC_GREEN,
				CONST_ME_PURPLEENERGY, CONST_ME_BIGPLANTS
			}
			doSendMagicEffect(randPos, effects[math.random(1, #effects)])
		end, i * 100)
	end

	-- Fire burst around boss
	local around = {
		{x = BOSS_SPAWN_POS.x + 1, y = BOSS_SPAWN_POS.y},
		{x = BOSS_SPAWN_POS.x - 1, y = BOSS_SPAWN_POS.y},
		{x = BOSS_SPAWN_POS.x, y = BOSS_SPAWN_POS.y + 1},
		{x = BOSS_SPAWN_POS.x, y = BOSS_SPAWN_POS.y - 1}
	}
	for _, pos in ipairs(around) do
		pos.z = BOSS_SPAWN_POS.z
		doSendMagicEffect(pos, CONST_ME_FIREAREA)
	end

	-- Build-up
	doSendMagicEffect(BOSS_SPAWN_POS, CONST_ME_YELLOW_RINGS)
	doSendAnimatedText(BOSS_SPAWN_POS, "AWAKENING...", TEXTCOLOR_TEAL)

	for i = 1, 5 do
		addEvent(function()
			doSendMagicEffect(BOSS_SPAWN_POS, CONST_ME_THUNDER)
			doSendAnimatedText(BOSS_SPAWN_POS, string.rep(".", i), TEXTCOLOR_PURPLE)
		end, i * 400)
	end

	-- Start Imba sequence
	addEvent(doImbaEffects, 2200, 1)
end

function doImbaEffects(round)
	if round <= 40 then
		local fx, fy, z = BOSS_SPAWN_POS.x, BOSS_SPAWN_POS.y, BOSS_SPAWN_POS.z
		local p1 = {x = fx - 3, y = fy - 3, z = z}
		local p2 = {x = fx + 3, y = fy - 3, z = z}
		local p3 = {x = fx + 3, y = fy + 3, z = z}
		local p4 = {x = fx - 3, y = fy + 3, z = z}

		doSendDistanceShoot(p1, p2, CONST_ANI_FIRE)
		doSendDistanceShoot(p2, p3, CONST_ANI_FIRE)
		doSendDistanceShoot(p3, p4, CONST_ANI_FIRE)
		doSendDistanceShoot(p4, p1, CONST_ANI_FIRE)

		addEvent(doImbaEffects, 150, round + 1)
	else
		local fx, fy, z = BOSS_SPAWN_POS.x, BOSS_SPAWN_POS.y, BOSS_SPAWN_POS.z
		local corners = {
			{x = fx - 3, y = fy - 3, z = z},
			{x = fx + 3, y = fy - 3, z = z},
			{x = fx + 3, y = fy + 3, z = z},
			{x = fx - 3, y = fy + 3, z = z}
		}
		for _, from in ipairs(corners) do
			doSendDistanceShoot(from, BOSS_SPAWN_POS, CONST_ANI_DEATH)
		end
		doSendMagicEffect(BOSS_SPAWN_POS, CONST_ME_FIREWORK_YELLOW)
		doSendAnimatedText(BOSS_SPAWN_POS, "THE GATE OPENS!", TEXTCOLOR_RED)
		doSummonCreature(BOSS_NAME, BOSS_SPAWN_POS)
	end
end

function onThink(interval)
	if getGlobalStorageValue(BOSS_SPAWNED_STORAGE) == 1 then
		return true
	end

	if not isRoomEmpty() then return true end
	if not hasAllRequiredItems() then return true end

	-- Set flag to prevent repeats
	setGlobalStorageValue(BOSS_SPAWNED_STORAGE, 1)
	sendEpicSummonEffects()
	return true
end