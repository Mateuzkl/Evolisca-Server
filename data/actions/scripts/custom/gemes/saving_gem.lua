local function GoBack(cid, hp, mp, pos)
	if(not isPlayer(cid)) then
		return
	end
	if getPlayerStorageValue(cid, "savegems") >= 1 then
	doSendMagicEffect(getThingPosition(cid), CONST_ME_BATS)
	doSendAnimatedText(getThingPosition(cid), "ByeBye!", COLOR_PURPLE)
	doTeleportThing(cid, pos)
	doSendMagicEffect(pos, CONST_ME_TELEPORT)
	local hp_now = getCreatureHealth(cid)
	local mp_now = getCreatureMana(cid)
         doCreatureAddHealth(cid, getCreatureMaxHealth(cid), 0, 0, true)
         doCreatureAddMana(cid, getCreatureMaxMana(cid))
     end
	return true
end
function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isKnight(cid)) then
		return doPlayerSendCancel(cid, "Knights are not able to use clock gem!")
	end
	if (exhaustion.check(cid, 17024)) then
		doPlayerSendCancel(cid, "You will be able to use this GEM again in  "..tostring(exhaustion.get(cid, 17024)).." seconds.")
		return true
	end
	
	local pos = getThingPosition(cid)
	local tile_info = getTileInfo(pos)
	if (tile_info.protection or tile_info.nopvp or tile_info.nologout or tile_info.house or tile_info.hardcore) then
		return doPlayerSendCancel(cid, "Cannot be used in special zones!")
	end

	local hp = getCreatureHealth(cid)
	local mp = getCreatureMana(cid)
	doPlayerSendCancel(cid, "Saved!")
			local n = math.max(100, item.actionid) + 1
	if item.actionid == 109 then
		doCreatureSay(cid, 'No charges left', TALKTYPE_ORANGE_1, false, cid)
		doRemoveItem(item.uid)
	else
		doItemSetAttribute(item.uid, 'aid', n)
		doCreatureSay(cid, 110-n .. ' charges left', TALKTYPE_ORANGE_1, false, cid)
	end
	exhaustion.set(cid, 17024, 60)
	doCreatureSetStorage(cid, "savegems", 1)
	addEvent(GoBack,10*1000, cid, hp, mp, pos)
	return true
end
