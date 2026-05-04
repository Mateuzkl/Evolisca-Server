function onCastSpell(cid, var)
	--x y
	-- local specs = getSpectators({x=1026, y=406, z=7}, 7, 2, false)
	-- doSendDistanceShoot(thingPos(cid), thingPos(pid), 28)
	local centerPos = thingPos(cid)
	-- local effects = {62,63,64,66}
	for i = 1, 4 do
		doSendMagicEffect({x=centerPos.x + math.random(-7,7), y=centerPos.y + math.random(-2, 2), z=7}, 66)
	end
	for i = 1, 2 do
		doSendMagicEffect({x=centerPos.x + math.random(-7,7), y=centerPos.y + math.random(-2, 2), z=7}, 19)
	end
	
	doSendAnimatedText({x=centerPos.x + math.random(-7,7), y=centerPos.y + math.random(-2, 2), z=7}, "Silence!", COLOR_RED)

	return true
end
