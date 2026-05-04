local config = {
	[6497] = {
		{ rate = 2500, item = 2160, count = { const = 100 }},
		{ rate = 1500, item = 8885, count = { const = 1 }},
		{ rate = 500, item = 2495, count = { const = 1 }},
		{ rate = 500, item = 7894, count = { const = 1 }},
		{ rate = 500, item = 2111, count = { const = 5 }}, -- snowballs
		{ rate = 500, item = 2688, count = { const = 8 }}, -- candy canes
		{ rate = 500, item = 2674, count = { const = 15 }}, -- red apples
		{ rate = 500, item = 2675, count = { const = 10 }}, -- oranges
		{ rate = 500, item = 2687, count = { const = 8 }}, -- cookies
		{ rate = 100, item = 8865, count = { const = 1 }},
		{ rate = 90, item = 40407, count = { const = 5 }},
		{ rate = 60, item = 9020, count = { const = 1 }},
		{ rate = 60, item = 15434, count = { const = 1 }},
		{ rate = 30, item = 8926, count = { const = 1 }},
		{ rate = 30, item = 25523, count = { const = 1 }},
		{ rate = 30, item = 7410, count = { const = 1 }},
		{ rate = 30, item = 2669, count = { const = 1 }},
		{ rate = 30, item = 41197, count = { const = 1 }},
		{ rate = 15, item = 13293, count = { const = 1 }},
		{ rate = 15, item = 41044, count = { const = 1 }},
		{ rate = 15, item = 12424, count = { const = 1 }},
		{ rate = 10, item = 2157, count = { const = 2 }},
		{ rate = 10, item = 11263, count = { const = 1 }},
		{ rate = 10, item = 41045, count = { const = 1 }},
		{ rate = 10, item = 41048, count = { const = 1 }},
		{ rate = 8, item = 24776, count = { const = 1 }}
	}
}

local sumOfRate = {}

for k,v in pairs(config) do
	sumOfRate[k] = 0
	for k2,v2 in pairs(v) do
		sumOfRate[k] = sumOfRate[k] + v2.rate
	end
end

function randomGift(itemid)
	local rand = math.random(1, sumOfRate[itemid])

	local subSum = 0
	local exactItem = nil
	for i,v in ipairs(config[itemid]) do
		if (subSum > rand) then
			if (i > 1) then
				exactItem = i-1
			end
			break
		end
		subSum = subSum + v.rate
		if (subSum >= rand) then
			exactItem = i
			break
		end
	end
	
	return exactItem
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local run = false
	
	for k,v in pairs(config) do
		if (k == item.itemid) then
			run = true
			break
		end
	end
	
	if (not run) then
		return false
	end
	
	local gift = randomGift(item.itemid)

	if (config[item.itemid][gift].count.const ~= nil) then
		local count_items = math.random(1, config[item.itemid][gift].count.const)
		doPlayerAddItem(cid, config[item.itemid][gift].item, count_items)
	else
		doPlayerAddItem(cid, config[item.itemid][gift].item, math.random(config[item.itemid][gift].count.min, config[item.itemid][gift].count.max))
	end
	
	doSendMagicEffect(fromPosition, CONST_ME_GIFT_WRAPS)
	doRemoveItem(item.uid, 1)
	return true
end