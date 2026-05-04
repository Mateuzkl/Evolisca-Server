local teleport = {itemid = 1387, actionid = 15114} -- Enter the itemid and the actionid of the teleport.
local teleportPosition = {x = 1073, y = 638, z = 7, stackpos = 1} -- Where should the teleport be spawned when you finnish the puzzle?
local newPosition = {x = 1077, y = 632, z = 7} -- Where should you get teleported when you enter the teleport?
local position = {x = 1076, y = 640, z = 7} -- Position of the north west (top left) side of the puzzle area.
local magicEffect = 12 -- What effect will appear when you finnish the puzzle? Leave blank or write "nil" if you don't want any.

local function comparePos(pos1, pos2)
	return (pos1.x == pos2.x and pos1.y == pos2.y and pos1.z == pos2.z)
end


local function checkPillows(posx, posy, item)
	local returnValue = 1
	for gx = posx, posx + 2 do
		for gy = posy, posy + 2 do
			if getThingfromPos({x = gx, y = gy, z = position.z, stackpos = 1}).itemid ~= item then
				returnValue = 0
				break
			end
		end
	end
	return returnValue
end

function onStepIn(cid, item, pos)
	local getTeleport = getThingfromPos(teleportPosition)
	if getTeleport.itemid == teleport.itemid and getTeleport.actionid == teleport.actionid then
		doRemoveItem(getTeleport.uid, 1)
	end
	local getPillow = {}
	if(item.actionid == 15297) then -- horizontal
		for i = 0, 5 do
			getPillow[i + 1] = getThingfromPos({x = position.x + (i * 1), y = getPlayerPosition(cid).y, z = position.z, stackpos = 1})
		end
	elseif(item.actionid == 15298) then --vertical
		for i = 0, 5 do
			getPillow[i + 1] = getThingfromPos({x = getPlayerPosition(cid).x, y = position.y + (i * 1), z = position.z, stackpos = 1})
		end
	end
	doTransformItem(getPillow[1].uid, getPillow[6].itemid)
	for i = 1, 5 do
		doTransformItem(getPillow[i + 1].uid, getPillow[i].itemid)
	end
	if checkPillows(position.x, position.y, 1686) == 1 and checkPillows(position.x + 3, position.y, 1688) == 1 and checkPillows(position.x, position.y + 3, 1687) == 1 and checkPillows(position.x + 3, position.y + 3, 1689) == 1 then
		local newTeleport = doCreateTeleport(teleport.itemid, newPosition, teleportPosition)
		doItemSetAttribute(newTeleport, "aid", teleport.actionid)
		if magicEffect ~= nil then
			doSendMagicEffect(pos, magicEffect)
		end
	end
	doTransformItem(item.uid, 425)
	return true
end
