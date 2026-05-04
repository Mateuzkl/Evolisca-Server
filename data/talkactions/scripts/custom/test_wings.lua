function onSay(cid, words, param, channel)
	    if(param == '') then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "ddfdfdfd ")
        return true
    end
    local t = string.explode(param, ",")
    local tmp = getCreatureOutfit(cid)
    tmp.lookType = 128
    tmp.lookHead = 133
	tmp.lookBody = 133
	tmp.lookLegs = 133
	tmp.lookFeet = 133
	tmp.lookAura = t[1]
	tmp.lookWings = t[2]
	doCreatureChangeOutfit(cid, tmp)
	  return true
    end