local items = {
	[41273] = {shaderId = 1, shaderName = "Outfit Rainbow"},
	[19365] = {shaderId = 2, shaderName = "Outfit Heat"},
	[19364] = {shaderId = 3, shaderName = "Outfit Party"},
}

function onUse(cid, item)
	local shader_id = items[item.itemid]
	if not shader_id then
		print("Item with ID: " .. item.itemid .. " Not registered in the table.")
		return true
	end
	
	doPlayerSendTextMessage(cid, 22, "You won the outfit shader: " .. shader_id.shaderName)
	doPlayerAddShader(cid, 1)
	print(doPlayerAddShader(cid, 1))
	doRemoveItem(item.uid, 1)
	return true
end