local config = {
	-- quests room
	[63402] = {
		name = "Quests Room",
		level = 820,
		premium = false,
		pos = {x = 809, y = 799, z = 5}
	},
	-- frost dragon in area 200-600
	[63403] = {
		name = "Frost Dragon Island",
		level = 200,
		premium = true,
		pos = {x = 1153, y = 603, z = 6}
	},
	--ice island in area 600-1200
	[63404] = {
		name = "Ice Island",
		level = 600,
		premium = true,
		pos = {x = 1954, y = 710, z = 7}
	},
	--Azure Island in area 1200-1800
	[63405] = {
		name = "Azure Island",
		level = 1200,
		premium = true,
		pos = {x = 2217, y = 624, z = 7}
	},
	--3000+ area
	[63406] = {
		name = "Rotten Golem",
		level = 3000,
		premium = false,
		pos = {x = 1945, y = 227, z = 15}
	},
	[63407] = {
		name = "Black Vixen",
		level = 3000,
		premium = false,
		pos = {x = 1520, y = 529, z = 15}
	},
	[63408] = {
		name = "Bragrumol",
		level = 3000,
		premium = false,
		pos = {x = 1343, y = 263, z = 7}
	},
	[63409] = {
		name = "Rorc",
		level = 3000,
		premium = true,
		pos = {x = 2460, y = 1401, z = 15}
	},
	[63410] = {
		name = "Boogy",
		level = 3000,
		premium = false,
		pos = {x = 2162, y = 1065, z = 15}
	},
	[63411] = {
		name = "Kollos",
		level = 3000,
		premium = false,
		pos = {x = 2418, y = 1110, z = 15}
	},
	[63412] = {
		name = "Spiky Carnivor",
		level = 3000,
		premium = false,
		pos = {x = 1882, y = 1586, z = 15}
	},
	[63413] = {
		name = "Weekly Boss area",
		level = 2500,
		premium = false,
		pos = {x = 807, y = 878, z = 7}
	},
	[63414] = {
		name = "Shadow Pupil",
		level = 4000,
		premium = false,
		pos = {x = 2008, y = 1504, z = 15}
	},
	[63415] = {
		name = "Ice City",
		level = 4000,
		premium = false,
		pos = {x = 1868, y = 3064, z = 6}
	},
	[63416] = {
		name = "Emerald Isle",
		level = 2500,
		premium = false,
		pos = {x = 5697, y = 2964, z = 6}
	}
}

function onStepIn(cid, item, position, fromPosition)
	if isPlayer(cid) then
		local item_uid = config[item.uid]
		if item_uid then
			if getPlayerLevel(cid) >= item_uid.level then
				if item_uid.premium == true then
					if isPremium(cid) then
						doTeleportThing(cid, item_uid.pos)
						doSendMagicEffect(getPlayerPosition(cid), 10)
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been teleported to "..item_uid.name..".")
					else
						doTeleportThing(cid, fromPosition, true)
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to be premium account to enter here.")
						doSendMagicEffect(getPlayerPosition(cid), 2)
					end
				elseif item_uid.premium == false then
					doTeleportThing(cid, item_uid.pos)
					doSendMagicEffect(getPlayerPosition(cid), 10)
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been teleported to "..item_uid.name..".")
				end
			else
				doTeleportThing(cid, fromPosition, true)
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to be level "..item_uid.level.." to enter here.")
				doSendMagicEffect(getPlayerPosition(cid), 2)
			end
		end
	end
	return true
end
