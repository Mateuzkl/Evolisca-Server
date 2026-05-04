local STORAGE = PlayerStorageKeys.time_in_dungeon
function onSay(cid, words, param, channel)
 local cur = math.max(getCreatureStorage(cid,STORAGE) - os.time(), 0)
 if cur == 0 then
 doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR, "You haven't started the dungeon yet.")
  return true
 end

 time = timeString(getCreatureStorage(cid, STORAGE) - os.time())
 doPlayerSendTextMessage(cid,MESSAGE_INFO_DESCR,"You have "..time.." left on your dungeon timer.")
 return true
end