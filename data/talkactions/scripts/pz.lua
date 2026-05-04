function onSay(cid, words, param, channel)
if not getCreatureCondition(cid, CONDITION_INFIGHT) then -- before is hasCondition.
return doPlayerSendCancel(cid, "You Don't Have Pz") and doSendMagicEffect(getThingPos(cid), 2)
end
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You Have To Wait " .. (math.floor(getInFightTicks(cid) / 1000) - os.time()) .. " Second For Pz.")
return true
end