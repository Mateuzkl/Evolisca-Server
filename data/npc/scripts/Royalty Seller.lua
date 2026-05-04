local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
 
function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end
 

local shopWindow = {}
local knight = {
     {id = 2265, buy = 150, name = "mana rune"},
     {id = 7588, buy = 150, name = "strong health potion"},
     {id = 7591, buy = 150, name = "great health potion"},
     {id = 8473, buy = 150, name = "ultimate health potion"},
     {id = 26031, buy = 150, name = "supreme health potion"},
     {id = 2272, buy = 150, name = "strong health rune"},
     {id = 2275, buy = 150, name = "great health rune"},
     {id = 2276, buy = 180, name = "supreme health rune"},
     {id = 2293, buy = 150, name = "magic wall rune"},
     {id = 2269, buy = 150, name = "wild growth rune"},
     {id = 2305, buy = 150, name = "fire bomb rune"},
     {id = 2261, buy = 150, name = "destroy field rune"},
     {id = 2301, buy = 150, name = "fire field rune"},
     {id = 2277, buy = 200, name = "energy field rune"}
}
 
 local mage = {
     {id = 7620, buy = 150, name = "mana potion"},
     {id = 7589, buy = 150, name = "strong mana potion"},
     {id = 7590, buy = 150, name = "great mana potion"},
     {id = 26029, buy = 150, name = "ultimate mana potion"},
     {id = 2297, buy = 150, name = "strong mana rune"},
     {id = 2296, buy = 150, name = "great mana rune"},
     {id = 2299, buy = 150, name = "supreme mana rune"},
     {id = 2293, buy = 150, name = "magic wall rune"},
     {id = 2269, buy = 150, name = "wild growth rune"},
     {id = 2305, buy = 150, name = "fire bomb rune"},
     {id = 2261, buy = 150, name = "destroy field rune"},
     {id = 2301, buy = 150, name = "fire field rune"},
     {id = 2277, buy = 200, name = "energy field rune"}
}
 

local paladin = {
     {id = 7620, buy = 150, name = "mana potion"},
     {id = 7589, buy = 150, name = "strong mana potion"},
     {id = 7590, buy = 150, name = "great mana potion"},
     {id = 26029, buy = 150, name = "ultimate mana potion"},
     {id = 2297, buy = 150, name = "strong mana rune"},
     {id = 2296, buy = 150, name = "great mana rune"},
     {id = 2299, buy = 150, name = "supreme mana rune"},
     {id = 2293, buy = 150, name = "magic wall rune"},
     {id = 2269, buy = 150, name = "wild growth rune"},
     {id = 2305, buy = 150, name = "fire bomb rune"},
     {id = 2261, buy = 150, name = "destroy field rune"},
     {id = 2301, buy = 150, name = "fire field rune"},
     {id = 2277, buy = 200, name = "energy field rune"}
}

local onBuy = function(cid, item, subType, amount, ignoreCap, inBackpacks)
    local price = shopWindow[item].Price*amount
     if canPay(cid, price) then
          doPay(cid, price)
         if isItemStackable(item) then
             doPlayerAddItem(cid, item, amount)
         else
             for x = 1, amount do
                 doPlayerAddItem(cid, item, 1)
             end 
         end
         selfSay("You have bought "..amount.."x "..getItemNameById(item).." for "..shopWindow[item].Price*amount.." gold coins.", cid)
         doSendMagicEffect(getCreaturePosition(cid), 140)
     else
         selfSay("You don't have enough money.", cid)
     end
     return true
end

local onSell = function(cid, item, subType, amount, ignoreCap, inBackpacks)
     if doPlayerRemoveItem(cid, item,amount) then
         -- if isItemStackable(item) then
             doPlayerAddItem(cid, 10553, shopWindow[item].Sells * amount)
              -- print("id = " .. shopWindow[item.id] .."")
         -- else
             -- for x = 1, amount do
                 -- doPlayerAddItem(cid, item, 1)
             -- end
         -- end
         doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have sold "..amount.."x "..shopWindow[item].Name.." for "..shopWindow[item].Sells*amount.." Points.")
     else
         selfSay("You don't have enough Hearts.", cid)
     end
     return true
end


 
 
function creatureSayCallback(cid, type, msg)
     if not npcHandler:isFocused(cid) then
         return false
     end


     if msgcontains(msg, 'trade') then
        if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 then
              for var, item in pairs(knight) do
             shopWindow[item.id] = {Price = item.buy, Sells = item.sell, Name = item.name}
         end
             openShopWindow(cid, knight, onBuy, onSell)
             return true
      end
  end

     return true
end
 
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())