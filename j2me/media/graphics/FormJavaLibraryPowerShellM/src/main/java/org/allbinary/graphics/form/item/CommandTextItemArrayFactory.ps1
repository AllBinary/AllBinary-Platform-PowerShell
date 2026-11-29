# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class CommandTextItemArrayFactory : JObject {
    [object] $list = $null
    [object] $visitorInterface = $null

    [void] initFields_CommandTextItemArrayFactory() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_CommandTextItemArrayFactory_1($visitorInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_CommandTextItemArrayFactory()
        $this.visitorInterface = $visitorInterface_l
        return $this
    }
    [object] getInstance_3($vector, $backgroundBasicColor, $foregroundBasicColor) {
        $vectorUtil = [VectorUtil]::getInstance_0()
        $size = $vectorUtil.getSize_1($vector)
        $this.list.clear_0()
        $textItem = $null
        $priorityLimit = 7
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $isLargeEnoughDisplayForBigMenu = ((($displayInfo.isPortrait_0() -and ($displayInfo.getLastHeight_0() -ge [ScreenInfo]::getInstance_0().MEDIUM_WIDTH))) -or (((-not $displayInfo.isPortrait_0()) -and ($displayInfo.getLastWidth_0() -ge [ScreenInfo]::getInstance_0().MEDIUM_WIDTH))))
        if (((-not $isLargeEnoughDisplayForBigMenu) -and ($size -gt 3))) {
            $priorityLimit = 3
        }
        $command = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $command = $vectorUtil.elementAt_2($vector, $index)
            if (($command.getPriority_0() -lt $priorityLimit)) {
                $aBoolean = $this.visitorInterface.visit_1($command)
                if ($aBoolean.booleanValue_0()) {
                    $textItem = [CommandTextItem]::new().jinit_CommandTextItem_5($command, [LcduiImageItem]::LAYOUT_DEFAULT, [StringUtil]::getInstance_0().EMPTY_STRING, $backgroundBasicColor, $foregroundBasicColor)
                    $this.list.add_1($textItem)
                }
            }
        }
        $textItemArray = [object[]]::new($this.list.size_0())
        $size2 = $textItemArray.Length
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $textItemArray[$index] = $this.list.objectArray[$index]
        }
        return $textItemArray
        return $null
    }
}


