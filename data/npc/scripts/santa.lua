random_items = {
{5,24776,1}, --  0.5% to get stamina refiller.
{8,11263,2}, -- 2% to get santa backpack
{10,41048,2}, -- 2% to get upgrade stones 
{20,41044,1}, -- 2% to get exp potion
{30,41045,1}, -- 3% to get loot potion
{40,2669,1}, -- 4% to get northern pikes
{50,2157,15}, -- 5% to get gold nuggets
{60,15434,1}, -- 5% to get Soul Pearls 
{60,8865,1}, -- 5% to get dark lord's cape
{70,9020,3}, -- 5% to get event tokens
{80,2157,10}, -- 8% to get 5 snowballs
{80,2157,8}, -- 8% to get 8 candy canes
{80,2157,6}, -- 8% to get ornamented brooch (ammo slot) 
{400,2157,4}, -- 40% to get 15 red apples
{450,2157,2}, -- 45% to get 10 oranges
{1000,2157,1} -- 100% to get 8 cookies
}
PRESENT_STORAGE = 678720 -- storage ID



local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)


function onCreatureAppear(cid)                npcHandler:onCreatureAppear(cid)             end
function onCreatureDisappear(cid)             npcHandler:onCreatureDisappear(cid)         end
function onCreatureSay(cid, type, msg)         npcHandler:onCreatureSay(cid, type, msg)     end
function onThink()                             npcHandler:onThink()                         end

function santaNPC(cid, message, keywords, parameters, node)
    if(not npcHandler:isFocused(cid)) then
        return false
    end
    if (parameters.present == true) then
        if (getPlayerStorageValue(cid, PRESENT_STORAGE) < 1) then
            local item = {}
            local reward = 0
            local count = ""
            for i = 1, #random_items do
                item = random_items[i]
                if (math.random(0,999) < item[1]) then
                    reward = item[2]
                    subType = item[3]
                    if subType > 1 then
                        count = subType .. " "
                    end
                    break
                end
            end

            if getPlayerLevel(cid) < 200 then
                npcHandler:say('So sorry you need level 200 or above to can get reward.', cid)
                  return true
			end
            doPlayerAddItem(cid, reward, subType)
            setPlayerStorageValue(cid, PRESENT_STORAGE, 1)
            npcHandler:say('HO HO HO! You were good like a little dwarf this year! I got ' .. count .. getItemNameById(reward) .. ' for you.', cid)
        else
            npcHandler:say('I gave you a present already.', cid)
        end
    else
        npcHandler:say('Come back when you start behaving good.', cid)
    end
    npcHandler:resetNpc()
    return true
end
 
npcHandler:setMessage(MESSAGE_GREET, "Merry Christmas |PLAYERNAME|. I'm Santa Claus. I got presents for good children.  ({present}).")

local noNode = KeywordNode:new({'no'}, santaNPC, {present = false})
local yesNode = KeywordNode:new({'yes'}, santaNPC, {present = true})

local node = keywordHandler:addKeyword({'pre'}, StdModule.say, {npcHandler = npcHandler, onlyFocus = true, text = 'Were you good this year?'})
    node:addChildKeywordNode(yesNode)
    node:addChildKeywordNode(noNode)
npcHandler:addModule(FocusModule:new())  