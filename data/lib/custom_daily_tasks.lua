if not DailyTasksLib then
	DailyTasksLib = {}
end

DailyTasksLib.tasksStorage = 30000

DailyTasksLib.tasks = {
	--[[
	[1] = {
		name = "Example task 1", 
		levelMin = 1, 
		levelMax = 1000,
		monsters = {
			"Rat",
			"Cave Rat"
		},
		monstersCount = 3,
		rewards = {
			[1] = {storageid = 2070, value = 1, rewardString = "some other storage completed"},
			[2] = {itemid = 2400, count = 1},
			[3] = {money = 20000},
			[4] = {points = 10}	-- premium points
		}
	},
	]]--
	[1] = {
        name = "Skeleton", 
        levelMin = 8, 
        levelMax = 200,
        monsters = {
            "Skeleton"
        },
        monstersCount = 150,
        rewards = {
            [1] = {storageid = 679030, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 40407, count = 2}
        }
    },
	[2] = {
        name = "Demon Skeleton", 
        levelMin = 8, 
        levelMax = 200,
        monsters = {
            "Demon Skeleton"
        },
        monstersCount = 300,
        rewards = {
            [1] = {storageid = 679031, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 40407, count = 2}
        }
    },
	[3] = {
        name = "Bog Raider", 
        levelMin = 8, 
        levelMax = 200,
        monsters = {
            "Bog Raider"
        },
        monstersCount = 300,
        rewards = {
            [1] = {storageid = 679032, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 40407, count = 3}
        }
    },
	[4] = {
        name = "Wailing Widow", 
        levelMin = 8, 
        levelMax = 200,
        monsters = {
            "Wailing Widow"
        },
        monstersCount = 300,
        rewards = {
            [1] = {storageid = 679033, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 40407, count = 3}
        }
    },
	--------------------------------------------------------
	[5] = {
        name = "Hero", 
        levelMin = 200, 
        levelMax = 600,
        monsters = {
            "Hero"
        },
        monstersCount = 400,
        rewards = {
            [1] = {storageid = 679034, value = 1},
            [2] = {money = 1000000},
            [3] = {itemid = 40407, count = 8}
        }
    },
	[6] = {
        name = "Serpent Spawn", 
        levelMin = 200, 
        levelMax = 600,
        monsters = {
            "Serpent Spawn"
        },
        monstersCount = 400,
        rewards = {
            [1] = {storageid = 679035, value = 1},
            [2] = {money = 1000000},
            [3] = {itemid = 40407, count = 3}
        }
    },
	[7] = {
        name = "Hero Boss", 
        levelMin = 350, 
        levelMax = 600,
        monsters = {
            "Elite Akrabuut"
        },
        monstersCount = 3,
        rewards = {
            [1] = {storageid = 679036, value = 1},
            [2] = {money = 1000000},
            [3] = {itemid = 40407, count = 8}
        }
    },
    [8] = {
        name = "Necromancer", 
        levelMin = 350, 
        levelMax = 600,
        monsters = {
            "Necromancer"
        },
        monstersCount = 600,
        rewards = {
            [1] = {storageid = 679037, value = 1},
            [2] = {money = 2000000},
            [3] = {itemid = 40407, count = 5}
        }
    },
    [9] = {
        name = "Hydra Boss", 
        levelMin = 350, 
        levelMax = 600,
        monsters = {
            "The Many"
        },
        monstersCount = 3,
        rewards = {
            [1] = {storageid = 679038, value = 1},
            [2] = {money = 4000000},
            [3] = {itemid = 40407, count = 5}
        }
    },
	[10] = {
        name = "Fury", 
        levelMin = 400, 
        levelMax = 800,
        monsters = {
            "Fury"
        },
        monstersCount = 700,
        rewards = {
            [1] = {storageid = 679039, value = 1},
            [2] = {money = 3000000},
            [3] = {itemid = 40407, count = 5}
        }
    },
	[11] = {
        name = "Warlock", 
        levelMin = 400, 
        levelMax = 800,
        monsters = {
            "Warlock"
        },
        monstersCount = 700,
        rewards = {
            [1] = {storageid = 679040, value = 1},
            [2] = {money = 3000000},
            [3] = {itemid = 40407, count = 5}
        }
    },
	[12] = {
        name = "Hellspawn", 
        levelMin = 500, 
        levelMax = 1000,
        monsters = {
            "Hellspawn"
        },
        monstersCount = 800,
        rewards = {
            [1] = {storageid = 679041, value = 1},
            [2] = {money = 4000000},
            [3] = {itemid = 40407, count = 5}
        }
    },
	--------------------------------------------------------
	[13] = {
        name = "Draken Elite Boss", 
        levelMin = 600, 
        levelMax = 1200,
        monsters = {
            "Paiz The Pauperizer"
        },
        monstersCount = 3,
        rewards = {
            [1] = {storageid = 679042, value = 1},
            [2] = {money = 10000000},
            [3] = {itemid = 40407, count = 15}
        }
    },
	[14] = {
        name = "Undead Dragon Boss", 
        levelMin = 600, 
        levelMax = 1200,
        monsters = {
            "Dracola"
        },
        monstersCount = 5,
        rewards = {
            [1] = {storageid = 679043, value = 1},
            [2] = {money = 10000000},
            [3] = {itemid = 40407, count = 15}
        }
    },
	[15] = {
        name = "Behemoth", 
        levelMin = 600, 
        levelMax = 1200,
        monsters = {
            "Behemoth"
        },
        monstersCount = 1000,
        rewards = {
            [1] = {storageid = 679044, value = 1},
            [2] = {money = 7000000},
            [3] = {itemid = 40407, count = 8}
        }
    },
	[16] = {
        name = "Lizard Chosen Boss", 
        levelMin = 600, 
        levelMax = 1200,
        monsters = {
			"Flamebound Fiend"
        },
        monstersCount = 1,
        rewards = {
            [1] = {storageid = 679045, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 32492, count = 1}
        }
    },
	--------------------------------------------------------
	[17] = {
        name = "The Hive", 
        levelMin = 800, 
        levelMax = 2000,
        monsters = {
            "Spitter",
             "Spidris",
              "Waspoid",
              "Crawler"
        },
        monstersCount = 5000,
        rewards = {
            [1] = {storageid = 679046, value = 1},
            [2] = {money = 10000000},
            [3] = {itemid = 40407, count = 8},
            [4] = {mount = 83} -- Silverneck mount
        }
    },
	[18] = {
        name = "Fungus Boss", 
        levelMin = 1000, 
        levelMax = 1800,
        monsters = {
            "Ancient Fungus"
        },
        monstersCount = 5,
        rewards = {
            [1] = {storageid = 679047, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 40407, count = 25}
        }
    },
	[19] = {
        name = "Malofur Mangrinder", 
        levelMin = 1200, 
        levelMax = 1800,
        monsters = {
            "Malofur Mangrinder"
        },
        monstersCount = 5000,
        rewards = {
            [1] = {storageid = 679048, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 40407, count = 15}
        }
    },
	[19] = {
        name = "Mercenary", 
        levelMin = 1200, 
        levelMax = 1800,
        monsters = {
            "Mercenary",
            "Mercenary Ranger"
        },
        monstersCount = 20000,
        rewards = {
            [1] = {storageid = 679049, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 40407, count = 15},
            [4] = {outfit = 101} -- Mercenary outfot
        }
    },
	[20] = {
        name = "Plaguesmith Boss", 
        levelMin = 1200, 
        levelMax = 1800,
        monsters = {
            "Molten Dread"
        },
        monstersCount = 1,
        rewards = {
            [1] = {storageid = 679050, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 40407, count = 40}
        }
    },
	[21] = {
        name = "Vexclaw", 
        levelMin = 1200, 
        levelMax = 1800,
        monsters = {
            "Vexclaw"
        },
        monstersCount = 8000,
        rewards = {
            [1] = {storageid = 679051, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 40407, count = 1}
        }
    },
	[22] = {
        name = "Rahemos Boss", 
        levelMin = 1200, 
        levelMax = 1800,
        monsters = {
            "Eldritchbane"
        },
        monstersCount = 5,
        rewards = {
            [1] = {storageid = 679052, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 40407, count = 40},
            [4] = {mount = 104} -- Dreadhare mount
        }
    },
	[23] = {
        name = "Gladiator", 
        levelMin = 1800, 
        levelMax = 4000,
        monsters = {
            "Gladiator"
        },
        monstersCount = 8000,
        rewards = {
            [1] = {storageid = 679053, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 40407, count = 20}
        }
    },
	[24] = {
        name = "Little Devil Boss", 
        levelMin = 1800, 
        levelMax = 4000,
        monsters = {
            "Zarabustor"
        },
        monstersCount = 1,
        rewards = {
            [1] = {storageid = 679054, value = 1},
            [2] = {money = 15000000},
            [3] = {itemid = 40407, count = 100},
            [4] = {outfit = 121} -- Lion of War outfot
        }
    },
    --------------------------------------------------------
	[25] = {
        name = "Rotten Golem", 
        levelMin = 1800, 
        levelMax = 4000,
        monsters = {
            "Rotten Golem"
        },
        monstersCount = 100,
        rewards = {
            [1] = {storageid = 2070, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 12668, count = 1}
        }
    },
	[26] = {
        name = "Rorc", 
        levelMin = 1800, 
        levelMax = 4000,
        monsters = {
            "Rorc"
        },
        monstersCount = 100,
        rewards = {
            [1] = {storageid = 2070, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 12668, count = 1}
        }
    },
	[27] = {
        name = "Shenlong", 
        levelMin = 1800, 
        levelMax = 4000,
        monsters = {
            "Shenlong"
        },
        monstersCount = 100,
        rewards = {
            [1] = {storageid = 2070, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 12668, count = 1}
        }
    },
	[28] = {
        name = "Jungle Warrior", 
        levelMin = 1800, 
        levelMax = 4000,
        monsters = {
            "Jungle Warrior"
        },
        monstersCount = 100,
        rewards = {
            [1] = {storageid = 2070, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 12668, count = 1}
        }
    },
	[29] = {
        name = "Kollos", 
        levelMin = 1800, 
        levelMax = 4000,
        monsters = {
            "Kollos"
        },
        monstersCount = 100,
        rewards = {
            [1] = {storageid = 2070, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 12668, count = 1}
        }
    },
	[30] = {
        name = "Kollos", 
        levelMin = 1800, 
        levelMax = 4000,
        monsters = {
            "Kollos"
        },
        monstersCount = 100,
        rewards = {
            [1] = {storageid = 2070, value = 1},
            [2] = {money = 100000},
            [3] = {itemid = 12668, count = 1}
        }
    }
}

function DailyTasksLib.hasTask(self, cid, taskId)
	local storage = getPlayerStorageValue(cid, self.tasksStorage)
	if storage and storage ~= -1 then
		storage = json.decode(storage)
		if storage then
			for _,v in ipairs(storage) do
				if v.taskId == taskId then
					return true
				end
			end
		end
	end

	return false
end

function DailyTasksLib.addTask(self, cid, taskId)
	local storage = getPlayerStorageValue(cid, self.tasksStorage)
	local tbl = nil
	if not storage or storage == -1 then
		tbl = {}
	else
		tbl = json.decode(storage)
	end
	table.insert(tbl, {taskId = taskId, count = 0})
	setPlayerStorageValue(cid, self.tasksStorage, json.encode(tbl))
end

function DailyTasksLib.onKill(self, cid, target, damage, flags)
	if not isPlayer(cid) or not isMonster(target) then
        return true
    end

    local targetName = getCreatureName(target)
    local taskIndex = 0
    for i,task in ipairs(self.tasks) do
        if table.contains(task.monsters, targetName) then
            taskIndex = i
            break
        end
    end

    if taskIndex == 0 then
        return true
    end
    
    if not self:hasTask(cid, taskIndex) then
        return true
    end
    local tbl = json.decode(getPlayerStorageValue(cid, self.tasksStorage))
    local task = self.tasks[taskIndex]
    local tblIndex = nil
    for i,v in ipairs(tbl) do
    	if v.taskId == taskIndex then
    		tblIndex = i
    	end
    end
    if not tbl or not tbl[tblIndex] or tbl[tblIndex].count >= task.monstersCount then
        return true
    end
    tbl[tblIndex].count = tbl[tblIndex].count + 1
    setPlayerStorageValue(cid, self.tasksStorage, json.encode(tbl))
    local msg = "[" .. task.name .. "]: " .. tbl[tblIndex].count .. "/" .. task.monstersCount .. " monsters killed. ("
    for i,v in ipairs(task.monsters) do
        msg = msg .. v .. "s"
        if i ~= #task.monsters then
            msg = msg .. ", "
        end
    end
    msg = msg .. ")"
    doPlayerSendChannelMessage(cid, nil, msg, TALKTYPE_CHANNEL_O, 13)
    if tbl[tblIndex].count == task.monstersCount then -- reward
        for _,v in ipairs(task.rewards) do
            if v.storageid then
                setPlayerStorageValue(cid, v.storageid, v.value)
            elseif v.itemid then
                doPlayerAddItem(cid, v.itemid, v.count)
            elseif v.money then
                doPlayerAddMoney(cid, v.money)
            elseif v.points then
            	addPlayerPoints(cid, v.points)
            elseif v.mount then
            	if not canPlayerRideMount(cid, v.mount) then
            	doPlayerAddMount(cid, v.mount)
            	addAttributePoint(cid)
            end
            elseif v.outfit then
            	if not canPlayerWearOutfit(cid, v.outfit, 3) then
            	doPlayerAddOutfitId(cid, v.outfit, 3)
            	addAttributePoint(cid)
            end
            end
        end
  --      doPlayerSendChannelMessage(cid, nil, "Congratulations, you finished daily task " .. task.name .. ".", TALKTYPE_CHANNEL_O, 13)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations, you finished daily task " .. task.name .. ".")
        setPlayerStorageValue(cid, PlayerStorageKeys.daily_tasks_points_storage, getPlayerStorageValue(cid, PlayerStorageKeys.daily_tasks_points_storage) + 1) -- add daily tasks points
    end
end
