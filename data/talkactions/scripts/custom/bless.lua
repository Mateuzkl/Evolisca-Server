local function canPay(cid, amount)
	return (getPlayerBalance(cid) >= amount or getPlayerMoney(cid) >= amount)
end

local function doPay(cid, ammount)
	if(doPlayerRemoveMoney(cid, ammount) or doPlayerWithdrawMoneyEx(cid, ammount)) then
		return true
	end
	return false
end
function onSay(cid, words, param)
	local money =(getPlayerLevel(cid) * 180)
	local cc = (getPlayerLevel(cid) * 180) /10000
if getPlayerBlessing(cid, 1) or getPlayerBlessing(cid, 2) or getPlayerBlessing(cid, 3) or getPlayerBlessing(cid, 4) or getPlayerBlessing(cid, 5) or getPlayerBlessing(cid, 6) then
doPlayerSendCancel(cid,'You have already got one or more blessings!')
else
if(canPay(cid, money)) then
	   doPay(cid, money)
doPlayerAddBlessing(cid, 1)
doPlayerAddBlessing(cid, 2)
doPlayerAddBlessing(cid, 3)
doPlayerAddBlessing(cid, 4)
doPlayerAddBlessing(cid, 5)
doPlayerAddBlessing(cid, 6)
local position = getCreaturePosition(cid)
            doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
            for i = 1, 30 do
doSendDistanceShoot({x = position.x + math.random(-12 ,12), y = position.y + math.random(-12 ,12), z = position.z}, position, 30)
end
doSendMagicEffect(getPlayerPosition(cid), 28)
doPlayerSendTextMessage(cid,MESSAGE_EVENT_ADVANCE, 'You have been blessed by the gods!')
else
doPlayerSendCancel(cid, "You need "..cc.." crsytal coins to get blessed!")
end
end
return TRUE
end