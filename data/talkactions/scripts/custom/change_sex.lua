function onSay(cid, words, param)
	if isPlayer(cid) then
	local params = string.explode(param, ",")
	if (exhaustion.get (cid, 99911)) then
        doPlayerSendCancel (cid, "You must wait "..exhaustion.get (cid, 99911).. " to use this command again!")
return true
end
		sendCataWindowChangeSex(cid)
		exhaustion.set(cid, 99911, 30)
	end
	return true
end
