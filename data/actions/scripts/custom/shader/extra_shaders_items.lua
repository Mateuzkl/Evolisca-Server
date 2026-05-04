local config = {
	-- armoured war horse
	[41270] = {
		msg = "You have unlocked Charged Venom Shader.",
		cancel_msg = "You already have Charged Venom Shader.",
		shader_id = 26
	},
	-- shadow draptor
	[10503] = {
		msg = "You have got Bloohs Shader.",
		cancel_msg = "You already have Bloohs Shader.",
		shader_id = 37
	},
	[41273] = {
		msg = "You have got Cinetic Shader.",
		cancel_msg = "You already have Cinetic Shader.",
		shader_id = 32
	}
}


function onUse(cid, item, frompos, item2, topos)
	if isPlayer(cid) then
		local item_id = config[item.id]
		if(not canPlayerWearShader(cid, item_id.shader_id)) then
			doPlayerAddShader(cid, item_id.shader_id)
			doRemoveItem(item.uid, 1)
			doSendMagicEffect(getPlayerPosition(cid), 28)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.msg)
			addAttributePoint(cid)
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.cancel_msg)
			doSendMagicEffect(getPlayerPosition(cid), 2)
		end
	end
	return true
end
