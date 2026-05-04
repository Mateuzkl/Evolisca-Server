local config = {
	[45933] = { -- Parrot Wings 
		msg = "You have unlocked Parrot Wings.",
		cancel_msg = "You already have Parrot Wings.",
		wing_id = 21
	},
	[40866] = { -- Green Crystal Wings
		msg = "You have unlocked Green Crystal Wings.",
		cancel_msg = "You already have Green Crystal Wings.",
		wing_id = 25
	},
	[11115] = { -- Green Crystal Wings
		msg = "You have unlocked Electromagnetic Wings.",
		cancel_msg = "You already have Electromagnetic Wings.",
		wing_id = 30
	},
	[45688] = { -- Green Crystal Wings 36407
		msg = "You have unlocked Steel Wings.",
		cancel_msg = "You already have Steel Wings.",
		wing_id = 32
	},
	[36407] = { -- Green Crystal Wings 36407
		msg = "You have unlocked Rainbow Wings.",
		cancel_msg = "You already have Rainbow Wings.",
		wing_id = 29
	},
	[42181] = { -- Green Crystal Wings
		msg = "You have unlocked Bora Wings.",
		cancel_msg = "You already have Bora Wings.",
		wing_id = 24
	}
}


function onUse(cid, item, frompos, item2, topos)
	if isPlayer(cid) then
		local item_id = config[item.id]
		if(not canPlayerWearWing(cid, item_id.wing_id)) then
			doPlayerAddWings(cid, item_id.wing_id)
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
