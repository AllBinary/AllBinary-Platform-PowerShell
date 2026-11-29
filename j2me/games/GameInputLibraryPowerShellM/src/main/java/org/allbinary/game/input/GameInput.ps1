# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameInput : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $gameKeyEventList = $null
    [object] $removalGameKeyEventList = $null
    [object] $isRemoveDuplicateKeyPresses = $false

    [void] initFields_GameInput() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_GameInput_2($gameKeyEventList_l, $removalGameKeyEventList_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameInput()
        $this.gameKeyEventList = $gameKeyEventList_l
        $this.removalGameKeyEventList = $removalGameKeyEventList_l
        $this.isRemoveDuplicateKeyPresses = [Features]::getInstance_0().isFeature_1([InputFeatureFactory]::getInstance_0().REMOVE_DUPLICATE_KEY_PRESSES)
        return $this
    }
    [void] add_1($gameKeyEvent) {
        if (($this.isRemoveDuplicateKeyPresses -and $this.gameKeyEventList.contains_1($gameKeyEvent))) {
            return
        }
        if ((-not [JR]::isNull($gameKeyEvent))) {
            $this.gameKeyEventList.add_1($gameKeyEvent)
        } else {
            $this.logUtil.putF_3('Danger Passed Null GameKeyEvent', $this, $this.commonStrings.ADD)
        }
    }
    [void] addForRemoval_1($gameKeyEvent) {
        $this.removalGameKeyEventList.add_1($gameKeyEvent)
    }
    [object] isForRemoval_1($gameKeyEvent) {
        return $this.removalGameKeyEventList.contains_1($gameKeyEvent)
        return $null
    }
    [void] clear_0() {
        $this.gameKeyEventList.clear_0()
    }
    [void] removeNonAIInputGameKeyEvents_0() {
        $list = $this.gameKeyEventList
        $gameKeyEvent = $null
        $index = $list.size_0()
        for (; ((--$index) -ge 0); ) {
            $gameKeyEvent = $list.objectArray[$index]
            if (($gameKeyEvent.getSourceId_0() -ne 1)) {
                $list.removeAt_1($index)
            }
        }
    }
    [void] update_0() {
        $removeList = $this.removalGameKeyEventList
        $list = $this.gameKeyEventList
        $size = $removeList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $removeList.objectArray[$index]
            $index2 = $list.size_0()
            for (; ((--$index2) -ge 0); ) {
                if (([JR]::eq($list.objectArray[$index2], $anyType))) {
                    $list.removeAt_1($index2)
                }
            }
        }
        $removeList.clear_0()
    }
    [object] getRemovalGameKeyEventList_0() {
        return $this.removalGameKeyEventList
        return $null
    }
    [object] getGameKeyEventList_0() {
        return $this.gameKeyEventList
        return $null
    }
}


