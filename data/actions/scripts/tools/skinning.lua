local SKINS = {
	[5908] = {
		-- Minotaurs
		[41021] = {1200, 5905}, --- Alptramun [vampire dust]
		[41022] = {10000, 5883}, --- apes dung [ape fur]
		[41025] = {2000, 5881} --- lizard scales
	},
	[5942] = {
		-- Demon
		[41028] = {3000, 5906}
	}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local skin = SKINS[item.itemid][itemEx.aid]
	if(skin == nil or getItemAttribute(itemEx.uid, "summon") ~= nil) then
		doPlayerSendDefaultCancel(cid, RETURNVALUE_NOTPOSSIBLE)
		return true
	end

	local random = math.random(1, 100000)
	local effect =  CONST_ME_MAGIC_GREEN
	local remove = true
	if itemEx.itemid == 41162 then
	if(type(skin[1]) == 'table') then
		local added = false
		for _, _skin in ipairs(skin) do
			if(random <= _skin[1]) then
				doPlayerAddItem(cid, _skin[2], _skin[3] or 1)
				added = true
				break
			end
		end

		if(not added and itemEx.itemid == 8961) then
			effect = CONST_ME_POFF
			remove = false
		end
	elseif(random <= skin[1]) then
		doPlayerAddItem(cid, skin[2], skin[3] or 1)
	else
		effect = CONST_ME_POFF
	end

	doSendMagicEffect(toPosition, effect)
	if(remove) then
		doRemoveItem(itemEx.uid, 1)
	end
end
	return true
end
