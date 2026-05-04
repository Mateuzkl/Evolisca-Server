function isNotPromoted(cid)
	return isInArray({1,2,3,4}, getPlayerVocation(cid))
end

function isPromotedOnce(cid)
	return isInArray({5,6,7,8}, getPlayerVocation(cid))
end

function isSorcerer(cid, promoted)
	local arr = {1, 5, 9}
	if(promoted) then
		table.remove(arr, 1)
	end

	return isInArray(arr, getPlayerVocation(cid))
end

function isDruid(cid, promoted)
	local arr = {2, 6, 10}
	if(promoted) then
		table.remove(arr, 1)
	end

	return isInArray(arr, getPlayerVocation(cid))
end

function isPaladin(cid, promoted)
	local arr = {3, 7, 11}
	if(promoted) then
		table.remove(arr, 1)
	end

	return isInArray(arr, getPlayerVocation(cid))
end

function isKnight(cid, promoted)
	local arr = {4, 8, 12}
	if(promoted) then
		table.remove(arr, 1)
	end

	return isInArray(arr, getPlayerVocation(cid))
end

function isRookie(cid, promoted)
	return not promoted and getPlayerVocation(cid) == 0
end

function isCrusader(cid)
	return (getPlayerVocation(cid) == 12)
end

function isArcher(cid)
	return (getPlayerVocation(cid) == 11)
end

function isWizard(cid)
	return (getPlayerVocation(cid) == 9)
end

function isPriest(cid)
	return (getPlayerVocation(cid) == 10)
end

function getVocName(voc_id)
	local ret = ""
	if(voc_id == 1) then
		ret = "sorcerer"
	elseif(voc_id == 2) then
		ret = "druid"
	elseif(voc_id == 3) then 
		ret = "paladin"
	elseif(voc_id == 4) then 
		ret = "knight"
	elseif(voc_id == 5) then 
		ret = "master sorcerer"	
	elseif(voc_id == 6) then 
		ret = "elder druid"
	elseif(voc_id == 7) then 
		ret = "royal paladin"
	elseif(voc_id == 8) then 
		ret = "elite knight"
	elseif(voc_id == 9) then 
		ret = "wizard"
	elseif(voc_id == 10) then 
		ret = "priest"
	elseif(voc_id == 11) then 
		ret = "archer"
	elseif(voc_id == 12) then 
		ret = "crusader"
	end
	
	return ret
end