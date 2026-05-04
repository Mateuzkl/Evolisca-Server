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

 local event_list = {
     {id = 42180, buy = 80, name = "Energy Balls Aura"},
     {id = 42181, buy = 80, name = "Bora Wing Coin"},
     {id = 41273, buy = 80, name = "Cinetic Shader Coin"},
     {id = 42184, buy = 80, name = "Pharaoh Coin"},
     {id = 42174, buy = 80, name = "Ebony Tiger Coin"},
     {id = 40398, buy = 80, name = "Event Exp Potion"},
     {id = 44476, buy = 100, name = "Santa Talent Ahau"}
}


local onBuy = function(cid, item, subType, amount, ignoreCap, inBackpacks)
     if getPlayerItemCount(cid, 40868) >= shopWindow[item].Price*amount then
         doPlayerRemoveItem(cid, 40868, shopWindow[item].Price*amount)
         local info = {
                    currencyValue = getPlayerItemCount(cid, 40868)
                     }
                    doSendPlayerExtendedOpcode(cid,230, json.encode({action = "CurrencyUpdate", data = info}))
         if isItemStackable(item) then
             doPlayerAddItem(cid, item, amount)
         else
             for x = 1, amount do
                 doPlayerAddItem(cid, item, 1)
             end 
         end
         selfSay("You have bought "..amount.."x "..getItemNameById(item).." for "..shopWindow[item].Price*amount.." event tokens.", cid)
         doSendMagicEffect(getCreaturePosition(cid), 140)
     else
         selfSay("You don't have enough event tokens.", cid)
     end
     return true
end

if msgcontains(msg, 'trade') then
  if (exhaustion.check(cid, 17105)) then
        selfSay("You will be able to use the event/store again in  "..exhaustion.get(cid, 17105).." seconds.", cid)
        return true
   end
   exhaustion.set(cid, 17105, 2)
    local info = {
    npcName = "Events Master",
    currencyId = 8192,
    currencyValue = getPlayerItemCount(cid, 40868),
    currencyName = getItemInfo(40868).name,
    currencyNDName = "token",
    npcOutfit = {
         type = getCreatureOutfit(getCreatureByName("Events Master")).lookType,
         head = getCreatureOutfit(getCreatureByName("Events Master")).lookHead,
         body = getCreatureOutfit(getCreatureByName("Events Master")).lookBody,
         legs = getCreatureOutfit(getCreatureByName("Events Master")).lookLegs,
         feet = getCreatureOutfit(getCreatureByName("Events Master")).lookFeet,
         addons = getCreatureOutfit(getCreatureByName("Events Master")).lookAddons,
         mount = getCreatureOutfit(getCreatureByName("Events Master")).lookMount
    }
}

doSendPlayerExtendedOpcode(cid,230, json.encode({action = "NPCInfo", data = info}))
              for var, item in pairs(event_list) do
             shopWindow[item.id] = {Price = item.buy, Sells = item.sell, Name = item.name}
         end
             openShopWindow(cid, event_list, onBuy, onSell)
             return true
      end
end
 
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())