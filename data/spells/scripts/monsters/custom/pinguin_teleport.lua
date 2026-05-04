local position = {x=0, y=0, z=0}

local positions_to_tp = {
{x = 1162, y = 950, z = 7},
{x = 1182, y = 949, z = 7},
{x = 1148, y = 965, z = 7},
{x = 1135, y = 941, z = 7}
}

function onCastSpell(cid, var)
	local cid_pos = thingPos(cid)
	if(position.x ~= 0) then
		local abs_x = math.abs(cid_pos.x - position.x)
		local abs_y = math.abs(cid_pos.y - position.y)
		if(abs_y <= 10 and abs_x <= 10) then
			doCreatureSay(cid, "BYE! BYE!", TALKTYPE_MONSTER_SAY)
			doTeleportThing(cid, positions_to_tp[math.random(1,3)], false, true)
			for i = 1, 20 do
				doSendDistanceShoot(cid_pos, {x = cid_pos.x + math.random(-7, 7), y = cid_pos.y + math.random(-5, 5), z = cid_pos.z}, 4)
			end
			local specs = getSpectators(cid_pos, 5, 5, false)
			if(specs and #specs >= 1) then
				for _, pid in ipairs(specs) do
					if(isPlayer(pid)) then
						doPlayerSendTextMessage(pid, MESSAGE_STATUS_CONSOLE_ORANGE, "Penguin Runner dissapeared!")
					end
				end
			end
		end
	end
	
	position = cid_pos
	return true
end
