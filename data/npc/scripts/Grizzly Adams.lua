local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
local talkState = {}
 
function onCreatureAppear(cid)                          npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid)                       npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg)                  npcHandler:onCreatureSay(cid, type, msg) end
function onThink()                                      npcHandler:onThink() end

local choose = {}
local cancel = {}

function creatureSayCallback(cid, type, msg)
	if(not npcHandler:isFocused(cid)) then
		return false
	end

	local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_PRIVATE and 0 or cid


	if isInArray({"tasks", "task", "mission"}, msg:lower()) then
		--[[local dayNow = os.date("%d")
        local todayStorage = getCreatureStorage(cid, PlayerStorageKeys.what_is_task_repeat_date)
         if (tonumber(dayNow) ~=  tonumber(todayStorage)) then
            doCreatureSetStorage(cid, PlayerStorageKeys.what_is_task_repeat_date, dayNow) 
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_again, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_chest, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.dungeons_Today, 0) 
             for i = 48951, 49012 do
            doCreatureSetStorage(cid, i, 0)
        end
    end]]--
		
  if (exhaustion.check(cid, 17106)) then
		selfSay("You will be able to use the task board again in  "..exhaustion.get(cid, 17106).." seconds.", cid)
		return true
   end
   exhaustion.set(cid, 17106, 2)
		if #openTaskModule(cid) > 0 then
			doSendPlayerExtendedOpcode(cid,30, json.encode({action = "open", data = openTaskModule(cid)}))
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "We don't have any task for you right now.")
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
