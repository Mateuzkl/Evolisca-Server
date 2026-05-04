local STORAGE = PlayerStorageKeys.spawn_parchment_1
function onSay(cid, words, param, channel)
 local cur = math.max(getCreatureStorage(cid,STORAGE) - os.time(), 0)
 if cur == 0 then
 doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR, "You don't have spawn ground area.")
  return true
 end

 time = timeString(getCreatureStorage(cid, STORAGE) - os.time())
 doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR,"You have "..time.." left on Spawn hunt ground.")
 return true
end