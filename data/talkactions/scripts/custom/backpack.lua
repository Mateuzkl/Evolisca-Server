function onSay(cid, words, param)
local params = string.explode(param, ",")
	if (exhaustion.get (cid, 99901)) then
        doPlayerSendCancel (cid, "You must wait "..exhaustion.get (cid, 99901).. " to use this command again!")
return true
end
	if params[1] == "green" then
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 1998, 1)
        doPlayerSendTextMessage(cid, 22,"You bought a green backpack!")
        doPay(cid, 10000)
        exhaustion.set(cid, 99901, 30)
        doSendMagicEffect(getPlayerPosition(cid), 80)
        else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
	end
--*********************************************************************************************
       elseif params[1] == "yellow" then
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 1999, 1)
        doPlayerSendTextMessage(cid, 22,"You bought a yellow backpack!")
        exhaustion.set(cid, 99901, 30)
        doPay(cid, 10000)
        doSendMagicEffect(getPlayerPosition(cid), 79)
        else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
	end
--*********************************************************************************************
       elseif params[1] == "red" then
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 2000, 1)
        exhaustion.set(cid, 99901, 30)
        doSendMagicEffect(getPlayerPosition(cid), 78)
        doPay(cid, 10000)
        doPlayerSendTextMessage(cid, 22,"You bought a red backpack!")
        else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
	end
--*********************************************************************************************
       elseif params[1] == "purple" then
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 2001, 1)
        doPlayerSendTextMessage(cid, 22,"You bought a purple backpack!")
        exhaustion.set(cid, 99901, 30)
        doSendMagicEffect(getPlayerPosition(cid), 91)
        doPay(cid, 10000)
        else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
	end
--*********************************************************************************************
       elseif params[1] == "blue" then
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 2002, 1)
        exhaustion.set(cid, 99901, 30)
        doSendMagicEffect(getPlayerPosition(cid), 81)
        doPay(cid, 10000)
        doPlayerSendTextMessage(cid, 22,"You bought a blue backpack!")
        else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
	end
--*********************************************************************************************
       elseif params[1] == "grey" then
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 2003, 1)
        exhaustion.set(cid, 99901, 30)
        doSendMagicEffect(getPlayerPosition(cid), 99)
        doPay(cid, 10000)
        doPlayerSendTextMessage(cid, 22,"You bought a grey backpack!")
        else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
	end
--*********************************************************************************************
        elseif params[1] == "golden" then
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 2004, 1)
        exhaustion.set(cid, 99901, 30)
        doSendMagicEffect(getPlayerPosition(cid), 102)
        doPay(cid, 10000)
        doPlayerSendTextMessage(cid, 22,"You bought a golden backpack!")
        else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
	end
--*********************************************************************************************
        elseif params[1] == "jewelled" then
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 5801, 1)
        exhaustion.set(cid, 99901, 30)
        doSendMagicEffect(getPlayerPosition(cid), 103)
        doPay(cid, 10000)
        doPlayerSendTextMessage(cid, 22,"You bought a jewelled backpack!")
        	else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
	end
--*********************************************************************************************
        elseif params[1] == "list" then
doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "use !bp [green_yellow_red_purple_blue_grey_golden_jewelled]")
	return true
--*********************************************************************************************
else
	if canPay(cid, 10000) then
        doPlayerAddItem(cid, 1988, 1)
        exhaustion.set(cid, 99901, 30)
        doSendMagicEffect(getPlayerPosition(cid), 124)
        doPay(cid, 10000)
        doPlayerSendTextMessage(cid, 22,"You bought a backpack!")
        	else
	doPlayerSendCancel(cid, "Sorry, you haven't got 1 crystal coin.")
	doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
	return true
end
end
	return true
end
