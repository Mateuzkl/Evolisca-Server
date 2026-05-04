local config = {
	[29033] = { -- dung mount
		msg = "You have unlocked Amaterasu Aura.",
		cancel_msg = "You already have Amaterasu Aura.",
		aura_id = 31
	},
	[45754] = { -- dung mount 10133
		msg = "You have unlocked Bora Aura.",
		cancel_msg = "You already have Bora Aura.",
		aura_id = 29
	},
	[10133] = { -- dung mount 
		msg = "You have unlocked Heavenly Aura.",
		cancel_msg = "You already have Heavenly Aura.",
		aura_id = 35
	},
	[11401] = { -- loot from boss
		msg = "You have unlocked Electromagnetic Aura.",
		cancel_msg = "You already have Electromagnetic Aura.",
		aura_id = 32
	},
	[41228] = { 
		msg = "You have unlocked Red Radiant Aura.",
		cancel_msg = "You already have Red Radiant Aura.",
		aura_id = 36
	},
	[42180] = { 
		msg = "You have unlocked Energy Balls Aura.",
		cancel_msg = "You already have Energy Balls Aura.",
		aura_id = 34
	}
}


function onUse(cid, item, frompos, item2, topos)
	if isPlayer(cid) then
		local item_id = config[item.id]
		if(not canPlayerWearAura(cid, item_id.aura_id)) then
			doPlayerAddAura(cid, item_id.aura_id)
			doRemoveItem(item.uid, 1)
			doSendMagicEffect(getPlayerPosition(cid), 28)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.msg)
			addAttributePoint(cid)
			doGratz(cid)
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.cancel_msg)
			doSendMagicEffect(getPlayerPosition(cid), 2)
		end
	end
	return true
end
