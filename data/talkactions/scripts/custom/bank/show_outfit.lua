function onSay(cid, words, param)
local vvvv = doCreateModalwindow(1, "Crafting", "Select the material:")

    doModalWindowAddChoice(vvvv,1, "Outfits")
    doModalWindowAddChoice(vvvv,2, "Mounts")
    doModalWindowAddChoice(vvvv,3, "Wings")
    doModalWindowAddChoice(vvvv,4, "Aura")
    doModalWindowAddChoice(vvvv,5, "Shaders")

    doModalWindowAddButton(vvvv,1, "Select")
    doModalWindowSetDefaultEnterButton(vvvv,1)
    doModalWindowAddButton(vvvv,2, "Cancel")
    doModalWindowSetDefaultEscapeButton(vvvv,2)
        
    doModalWindowSendToPlayer(vvvv,cid)
    return true
end