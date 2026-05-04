function sendToPlayerLuaCallResult(cid, ...)
   local n = select('#', ...)
   local result = setmetatable({ ... }, {
      __len = function()
         return n
      end,
   })

   local t = {}
   for i = 2, #result do
      local v = tostring(result[i])
      if v:len() > 0 then
         table.insert(t, v)
      end
   end

   if #t > 0 then
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, table.concat(t, ', '))
   end
end

function onSay(cid, words, param)
    
   sendToPlayerLuaCallResult(cid, pcall(loadstring(
      'local cid = ' .. cid .. ' ' ..
         'local pos = getCreaturePosition(cid) ' ..
         'local position = pos ' ..
         param
   )))

   return true
end