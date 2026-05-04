function onUse(cid, item, fromPosition, itemEx, toPosition)
   if item.itemid == 41988 then
     doTransformItem(itemEx.uid, 41990)
     addEvent (
       function ()
         doTransformItem(getThingfromPos(toPosition).uid, 41988)  
       end, 300 * 1000
     )
   end
end