local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)


function onCreatureAppear(cid)				npcHandler:onCreatureAppear(cid)			end
function onCreatureDisappear(cid)			npcHandler:onCreatureDisappear(cid)			end
function onCreatureSay(cid, type, msg)		npcHandler:onCreatureSay(cid, type, msg)	end
function onThink()							npcHandler:onThink()						end

function greetCallback(cid)
	return true
end

function creatureSayCallback(cid, type, msg)
	if not npcHandler:isFocused(cid) then
        return false
    end
	
	if msgcontains(msg, "tasks") then
		local takenTasks = getPlayerStorageValue(cid, DailyTasksLib.tasksStorage)
		if takenTasks ~= -1 then
			takenTasks = json.decode(takenTasks)
		end
		for i,v in ipairs(DailyTasksLib.tasks) do
			if takenTasks ~= -1 then
				for _,z in ipairs(takenTasks) do
					if z.taskId == i then
						selfSay("You already started the task\"" .. v.name .. "\" today.", cid)
						return true
					end
				end
			end
		end
		local eligibleTasks = {}
		local level = getPlayerLevel(cid)
		for i,v in ipairs(DailyTasksLib.tasks) do
			if level > v.levelMin and level < v.levelMax and takenTasks == -1 then
				v.index = i
				table.insert(eligibleTasks, v)
			end
		end
		if #eligibleTasks == 0 then
			selfSay("There are no daily tasks for you right now.", cid)
			return true
		end
		local task = eligibleTasks[math.random(1,#eligibleTasks)]
		local say = "You are assigned with a task " .. task.name .. "! You have to kill " .. task.monstersCount .. " specimens of monsters: "
		for i,v in ipairs(task.monsters) do
			say = say .. v
			if i ~= #task.monsters then
				say = say .. ", "
			else
				say = say .. "."
			end
		end
		say = say .. " After completing the task you will be awarded with "
		for i,v in ipairs(task.rewards) do
			local added = false
			if v.itemid then
				say = say .. v.count .. " of " .. getItemInfo(v.itemid).name
				added = true
			elseif v.money then
				say = say .. v.money .. " gold coin" .. (v.money > 1 and "s" or "") 
				added = true
			elseif v.points then
				say = say .. v.points .. " premium point" .. (v.points > 1 and "s" or "") 
				added = true	
			elseif v.storageid and v.rewardString then
				say = say .. v.rewardString
				added = true
			end

			if added and i ~= #task.rewards then
				say = say .. ", "
			end
		end

		say = say .. ". Go slay some monsters!"
		DailyTasksLib:addTask(cid, task.index)
		selfSay(say, cid)
	end
    return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
