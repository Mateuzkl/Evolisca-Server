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

  local dungeon_list = {
     {id = 41048, buy = 25, name = "Upgrade Stone"},
     {id = 41046, buy = 45, name = "Remove Upgraded Stone"},
     {id = 41197, buy = 55, name = "infinity Potion"},
     {id = 41052, buy = 120, name = "evolisca mana rune"}, --evolisca mana rune
     {id = 41050, buy = 120, name = "evolisca spirit rune"}, --evolisca spirit runes
     {id = 41049, buy = 120, name = "evolisca healing rune"}, --evolisca healing rune
     {id = 41284, buy = 150, name = "Flamefury Potion"}, --Flamefury Mage outfit
     {id = 25379, buy = 100, name = "platinum tokens"}, --platinum tokens
     {id = 25172, buy = 150, name = "silver tokens"}, --silver tokens
     {id = 45688, buy = 200, name = "silver foxmouse coin"}, --silver foxmouse coin
     {id = 41228, buy = 200, name = "radiant aura stone"}, --radiant aura stone
     {id = 41286, buy = 150, name = "sphinx parchment"} --Gold Sphinx mount
}


local onBuy = function(cid, item, subType, amount, ignoreCap, inBackpacks)
     if getPlayerItemCount(cid, 25376) >= shopWindow[item].Price*amount then
         doPlayerRemoveItem(cid, 25376, shopWindow[item].Price*amount)
         local info = {
                    currencyValue = getPlayerItemCount(cid, 25376)
                     }
                    doSendPlayerExtendedOpcode(cid,230, json.encode({action = "CurrencyUpdate", data = info}))
         if isItemStackable(item) then
             doPlayerAddItem(cid, item, amount)
         else
             for x = 1, amount do
                 doPlayerAddItem(cid, item, 1)
             end 
         end
         selfSay("You have bought "..amount.."x "..getItemNameById(item).." for "..shopWindow[item].Price*amount.." dungeon tokens.", cid)
         doSendMagicEffect(getCreaturePosition(cid), 140)
     else
         selfSay("You don't have enough dungeon tokens.", cid)
     end
     return true
end

if msgcontains(msg, 'trade') then
  if (exhaustion.check(cid, 17105)) then
        selfSay("You will be able to use the dungeon/store again in  "..exhaustion.get(cid, 17105).." seconds.", cid)
        return true
   end
   exhaustion.set(cid, 17105, 2)
    local info = {
    npcName = "Adrenius",
    currencyId = 22720,
    currencyValue = getPlayerItemCount(cid, 25376),
    currencyName = getItemInfo(25376).name,
    currencyNDName = "token",
    npcOutfit = {
         type = getCreatureOutfit(getCreatureByName("Adrenius")).lookType,
         head = getCreatureOutfit(getCreatureByName("Adrenius")).lookHead,
         body = getCreatureOutfit(getCreatureByName("Adrenius")).lookBody,
         legs = getCreatureOutfit(getCreatureByName("Adrenius")).lookLegs,
         feet = getCreatureOutfit(getCreatureByName("Adrenius")).lookFeet,
         addons = getCreatureOutfit(getCreatureByName("Adrenius")).lookAddons,
         mount = getCreatureOutfit(getCreatureByName("Adrenius")).lookMount
    }
}

doSendPlayerExtendedOpcode(cid,230, json.encode({action = "NPCInfo", data = info}))
              for var, item in pairs(dungeon_list) do
             shopWindow[item.id] = {Price = item.buy, Sells = item.sell, Name = item.name}
         end
             openShopWindow(cid, dungeon_list, onBuy, onSell)
             return true
      end

    if isInArray({"dungeon"}, msg:lower()) then
  if (exhaustion.check(cid, 17105)) then
        selfSay("You will be able to use the dungeon/store again in  "..exhaustion.get(cid, 17105).." seconds.", cid)
        return true
   end
   exhaustion.set(cid, 17105, 2)
        -- hena ht3mel check law hwa m3ah 3 or 6 dungs 3lshan el repeat w keda
        --if #available > 0 then
        --[[local dayNow = os.date("%d")
        local todayStorage = getCreatureStorage(cid, PlayerStorageKeys.what_is_dungeon_date)
         if (tonumber(dayNow) ~=  tonumber(todayStorage)) then
            doCreatureSetStorage(cid, PlayerStorageKeys.what_is_dungeon_date, dayNow) 
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_again, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_chest, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.dungeons_Today, 0) 
            for i = 48951, 49012 do
            doCreatureSetStorage(cid, i, 0)
        end
    end]]--
            doSendPlayerExtendedOpcode(cid, 70, json.encode({action = "open", data = sendDungeons()}))
        --else
        --  doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "We don't have any dungeons for you right now.")
        --end
    end
end
 
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())