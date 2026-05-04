local TYPE_EMPTY = 0
local TYPE_WATER = 1
function onUse(cid, item, fromPosition, itemEx, toPosition)
if(item.itemid == 2005 and itemEx.itemid == 8314 and item.type == TYPE_WATER) then --last bastion quest
      local trees = {{x = 1069, y = 1339, z = 7}, {x = 1073, y = 1339, z = 7}, {x = 1071, y = 1342, z = 7}}

      local total = 0
      for _, tree in ipairs(trees) do
        local tmp = thingPos(itemEx.uid)
        if(tmp.x == tree.x and tmp.y == tree.y and tmp.z == tree.z) then
          doTransformItem(itemEx.uid, 8313)
          addEvent(saveTransform, 1000 * 7, tree, 8313, 8314)
          doChangeTypeItem(item.uid, TYPE_EMPTY)
        end

        local check = getTileItemById(tree, 8313)
        if(check and check.uid > 0) then
          total = total + 1
        end
      end

      if(total == 3) then
        local grave = getTileItemById({x = 1071, y = 1340, z = 7}, 1406)
        if(grave and grave.uid > 0) then
          doTransformItem(grave.uid, 1387)
          doItemSetDestination(grave.uid, {x = 1056, y = 1333, z = 6})
          doCreateMonster("Bastions Spirit", {x = 1071, y = 1341, z = 7}, false, true, true)
          doSetStorage('bastionRevive', 1)
          addEvent(saveTransform, 1000 * 60 * 25, {x = 1071, y = 1340, z = 7}, 1387, 1406)
        end
      end

      return true
    end
     return true
    end