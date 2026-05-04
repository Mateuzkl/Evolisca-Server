function onUse(cid, item, fromPosition, itemEx, toPosition)
local check = getCreatureStorage(cid, PlayerStorageKeys.new_island_lvl_300_npc_mission)
   if isPlayer(cid) then
         if item.actionid == 15425 and check == 6 then
     doTeleportThing(cid, {x = 2511, y = 1196, z = 7}, false)
      end   
   end
   return true
end
