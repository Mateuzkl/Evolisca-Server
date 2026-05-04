UpgradeHandler = {
	levels = {
		[1] = {100, false, false},
		[2] = {50, false, false},
		[3] = {30, false, false},
		[4] = {25, false, false},
		[5] = {15, false, false},
		[6] = {10, false, false},
		[7] = {6, true, false},
		[8] = {4, true, false},
		[9] = {2, true, false},
		[10] = {1, true, false}
	},
	broadcast = 15,
	attributes = {
		["attack"] = 5,
		["defense"] = 5,
		["armor"] = 5,
		["moreweaponattack"] = 2,
		["criticalhitdamage"] = 1,
		["damageincrease"] = 1,
	--	["damagereduction"] = 1,
		["dodge"] = 1,
		["damagepenetration"] = 1,
		["lifeleech"] = 1,
		["manaleech"] = 1
	},
	message = {
		console = "Trying to upgrade %s to level +%s with %s%% success rate.",
		success = "You have upgraded %s to level +%s",
		fail = "You have failed in upgrade of %s to level +%s.",
		downgrade = "The upgrade level of %s has downgraded to +%s.",
		erase = "The upgrade level of %s has been erased.",
		maxlevel = "The targeted %s is already on max upgrade level.",
		notupgradeable = "This item is not upgradable.",
		broadcast = "The player %s was successful in upgrading %s to level +%s.\nCongratulations!",
		invalidtool = "This is not a valid upgrade tool.",
		toolrange = "This upgrade tool can only be used in items with level between +%s and +%s."
	},
	tools = {
	[41048] = {range = {0, 10}, info = {chance = 0, removeable = true}},	-- emberstones
	[41051] = {range = {0, 10}, info = {chance = 10, removeable = true}}	-- terrastones
},

isEquipment = function(self)
	local weaponType = self:getItemWeaponType()
	return ((weaponType > 0 and weaponType < 7) or self.item.armor ~= 0 or self.item.moreweaponattack ~= 0 or self.item.criticalhitdamage ~= 0 or self.item.damageincrease ~= 0 or self.item.dodge ~= 0 or self.item.damagereduction ~= 0 or self.item.damagepenetration ~= 0 or self.item.lifeleech ~= 0 or self.item.manaleech ~= 0)
end,

setItemName = function(self, name)
	return doItemSetAttribute(self.item.uid, "name", name)
end,

chance = function(self)
	local chances = {}
	chances.upgrade = (self.levels[self.item.level + 1][1] or 100)
	chances.downgrade = (self.item.level * 5)
	chances.erase = (self.item.level * 3)
	return chances
end
}

function UpgradeHandler:new(item)
	local obj, ret = {}
	obj.item = {}

	obj.item.level = 0
	obj.item.uid = item.uid
	for key, value in pairs(getItemInfo(item.itemid)) do
		obj.item[key] = value
	end

	ret = setmetatable(obj, {__index = function(self, index)
		if _G[index] then
			return (setmetatable({callback = _G[index]}, {__call = function(self, ...)
				return self.callback(item.uid, ...)
			end}))
		else
			return UpgradeHandler[index]
		end
	end})

	if ret:isEquipment() then
		ret:update(uid, item)
		return ret
	end
	return false
end


function UpgradeHandler:update(uid, item)
	local rarity = getItemAttribute(self.item.uid, "rarity")
	if rarity == nil then
		rarity = self.item.rarity
	end
	self.item.level = 0
	self.item.level = rarity
end

function UpgradeHandler:emberupgraderemove(uid, item)
	local rarity = getItemAttribute(self.item.uid, "rarity")
	if rarity == nil then
		rarity = self.item.rarity
	end
	self.item.level = rarity
	if (self.item.level >= 1) then
		self:setItemName(self.item.name)
		doItemSetAttribute(self.item.uid, "rarity", 0)
		doItemSetAttribute(self.item.uid, "nupg", 0)
		doItemSetAttribute(self.item.uid, "supg", 0)
		doItemEraseAttribute(self.item.uid, "description")
		for key, value in pairs(self.attributes) do
			if self.item[key] > 0 then
				doItemSetAttribute(self.item.uid, key, self.item[key])
			end
		end
		return "done"
	end
end

function UpgradeHandler:refine(uid, item)
	if not self.item then
		doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_BLUE, self.message.notupgradeable)
		return "miss"
	end	

	local rarity = getItemAttribute(self.item.uid, "rarity")
	if rarity == nil then
		rarity = self.item.rarity
	end

	local upgraded = getItemAttribute(self.item.uid, "supg")
	if upgraded == nil then
		upgraded = self.item.supg
	end

	local nupgraded = getItemAttribute(self.item.uid, "nupg")
	if nupgraded == nil then
		nupgraded = self.item.nupg
	end

	local tool = self.tools[item.itemid]

	if(tool == nil) then
		doPlayerSendTextMessage(uid, MESSAGE_EVENT_DEFAULT, self.message.invalidtool)
		return "miss"
	end

	if(self.item.level > #self.levels) then
		doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_RED, self.message.maxlevel:format(self.item.name))
		return "miss"
	end

	if(self.item.level < tool.range[1] or self.item.level >= tool.range[2]) then
		doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_RED, self.message.toolrange:format(unpack(tool.range)))
		return "miss"
	end

	local chance = (self:chance().upgrade + tool.info.chance)
	doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_BLUE, self.message.console:format(self.item.name, (self.item.level + 1), math.min(100, chance)))

	if(tool.info.removeable == true) then
		doRemoveItem(item.uid, 1)
	end

	if chance * 100 > math.random(1, 10000) then
		doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_ORANGE, self.message.success:format(self.item.name, (self.item.level + 1)))
		if (self.item.level + 1) >= self.broadcast then
			doBroadcastMessage(self.message.broadcast:format(getCreatureName(uid), self.item.name, (self.item.level + 1)))
		end
		doItemEraseAttribute(self.item.uid, "description")
		local desc = getItemAttribute(self.item.uid, 'description') or self.item.description
		doItemSetAttribute(self.item.uid, "description", "Upgrade Level: "..rarity+1 ..".".. (desc == '' and '' or '\n' .. desc))
		doItemSetAttribute(self.item.uid, "rarity", rarity + 1)
		if (item.itemid == 41048) then
			doItemSetAttribute(self.item.uid, "nupg", nupgraded + 1)
		end
		if (item.itemid == 41051) then
			doItemSetAttribute(self.item.uid, "supg", upgraded + 1)
		end


		for key, value in pairs(self.attributes) do
			if getItemAttribute(self.item.uid, key) ~= nil or self.item[key] ~= 0 then
				doItemSetAttribute(self.item.uid, key, (self.item.level > 0 and getItemAttribute(self.item.uid, key) or self.item[key]) + value)
			end
		end
		return "success"
	else
		if(self.levels[self.item.level][3] == true and (self:chance().erase * 100) > math.random(1, 10000)) then
			doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_RED, self.message.erase:format(self.item.name))
			self:setItemName(self.item.name)
			doItemSetAttribute(self.item.uid, "rarity", 0)
			doItemSetAttribute(self.item.uid, "nupg", 0)
			doItemSetAttribute(self.item.uid, "supg", 0)
			doItemEraseAttribute(self.item.uid, "description")
			for key, value in pairs(self.attributes) do
				if self.item[key] > 0 then
					doItemSetAttribute(self.item.uid, key, self.item[key])
				end
			end
		elseif(self.levels[self.item.level][2] == true and (self:chance().downgrade * 100) > math.random(1, 10000)) then
			doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_RED, self.message.downgrade:format(self.item.name, (self.item.level - 1)))
			doItemEraseAttribute(self.item.uid, "description")
			local desc = getItemAttribute(self.item.uid, 'description') or self.item.description
			doItemSetAttribute(self.item.uid, "description", "Upgrade Level: "..rarity-1 ..".".. (desc == '' and '' or '\n' .. desc))
			doItemSetAttribute(self.item.uid, "rarity", rarity - 1)
			if (item.itemid == 41048) then
				if nupgraded > 0 then
					doItemSetAttribute(self.item.uid, "nupg", nupgraded-1)
				else
					doItemSetAttribute(self.item.uid, "supg", upgraded-1)
				end
			end
			if (item.itemid == 41051) then
				if upgraded > 0 then
					doItemSetAttribute(self.item.uid, "supg", upgraded-1)
				else
					doItemSetAttribute(self.item.uid, "nupg", nupgraded-1)
				end
			end
			for key, value in pairs(self.attributes) do
				if getItemAttribute(self.item.uid, key) ~= nil or self.item[key] ~= 0 then
					doItemSetAttribute(self.item.uid, key, (self.item[key] + value * (self.item.level - 1)))
				end
			end
		else
			doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_RED, self.message.fail:format(self.item.name, (self.item.level + 1)))
		end
		return "fail"
	end
end
