function onSay(cid, words, param)
local params = string.explode(param, ",")
	if (exhaustion.get (cid, 99902)) then
        doSendMagicEffect(getPlayerPosition(cid), 0)
return true
end
	if isPlayer(cid) then
        sendCatacombWindowBoss(cid)
	    exhaustion.set(cid, 99902, 5)
		end
	return true
end
