function getPlayerTotalDamageIncrea(cid)
	local total = 0
    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		local item = getPlayerSlotItem(cid, i)
        if item.itemid > 0 then
            local value = getItemAttribute(item.uid, "damageincrease")
            if value ~= nil then
            total = total + value
            end
        end
    end
  return total
end

function getPlayerTotalDamageReduction(cid) 
	local total = 0
    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		local item = getPlayerSlotItem(cid, i)
        if item.itemid > 0 then
            local value = getItemAttribute(item.uid, "damagereduction")
            if value ~= nil then
            total = total + value
            end
        end
    end
  return total
end