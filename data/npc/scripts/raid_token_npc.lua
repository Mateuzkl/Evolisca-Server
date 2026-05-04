local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
 
function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local shopWindow = {}

function creatureSayCallback(cid, type, msg)

    if(not npcHandler:isFocused(cid)) then
        return false
    end

local shopWindow = {}

 local raid_list = {
     {id = 46221, buy = 60, name = "Super Spawn Parchment"},
     {id = 46293, buy = 80, name = "Rootwalker Chest"},
     {id = 46292, buy = 80, name = "Skybreaker Pegasus Heart"}
}


local onBuy = function(cid, item, subType, amount, ignoreCap, inBackpacks)
     if getPlayerItemCount(cid, 46236) >= shopWindow[item].Price*amount then
         doPlayerRemoveItem(cid, 46236, shopWindow[item].Price*amount)
         local info = {
                    currencyValue = getPlayerItemCount(cid, 46236)
                     }
                    doSendPlayerExtendedOpcode(cid,230, json.encode({action = "CurrencyUpdate", data = info}))
         if isItemStackable(item) then
             doPlayerAddItem(cid, item, amount)
         else
             for x = 1, amount do
                 doPlayerAddItem(cid, item, 1)
             end 
         end
         selfSay("You have bought "..amount.."x "..getItemNameById(item).." for "..shopWindow[item].Price*amount.." raid tokens.", cid)
         doSendMagicEffect(getCreaturePosition(cid), 140)
     else
         selfSay("You don't have enough raid tokens.", cid)
     end
     return true
end

if msgcontains(msg, 'trade') then
  if (exhaustion.check(cid, 17105)) then
        selfSay("You will be able to use the raid shop again in  "..exhaustion.get(cid, 17105).." seconds.", cid)
        return true
   end
   exhaustion.set(cid, 17105, 2)
    local info = {
    npcName = "Ehab",
    currencyId = 41267,
    currencyValue = getPlayerItemCount(cid, 46236),
    currencyName = getItemInfo(46236).name,
    currencyNDName = "token",
    npcOutfit = {
         type = getCreatureOutfit(getCreatureByName("Ehab")).lookType,
         head = getCreatureOutfit(getCreatureByName("Ehab")).lookHead,
         body = getCreatureOutfit(getCreatureByName("Ehab")).lookBody,
         legs = getCreatureOutfit(getCreatureByName("Ehab")).lookLegs,
         feet = getCreatureOutfit(getCreatureByName("Ehab")).lookFeet,
         addons = getCreatureOutfit(getCreatureByName("Ehab")).lookAddons,
         mount = getCreatureOutfit(getCreatureByName("Ehab")).lookMount
    }
}

doSendPlayerExtendedOpcode(cid,230, json.encode({action = "NPCInfo", data = info}))
              for var, item in pairs(raid_list) do
             shopWindow[item.id] = {Price = item.buy, Sells = item.sell, Name = item.name}
         end
             openShopWindow(cid, raid_list, onBuy, onSell)
             return true
      end
end
 
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())