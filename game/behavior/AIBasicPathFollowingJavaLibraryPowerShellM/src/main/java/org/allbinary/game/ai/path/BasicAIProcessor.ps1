# Generated Code Do Not Modify
# package org.allbinary.game.ai.path

class BasicAIProcessor : JObject {
    [object] $name = $null
    [object] $geographicMapCellHistory = $null
    [object] $geographicMapCellPositionBasicArrayList = $null
    [object] $geographicMapCellPathHistoryInfo = $null
    [object] $basicAI = $null
    [object] $geographicMapDirectionUtil = $null

    [void] initFields_BasicAIProcessor() {
        $this.geographicMapDirectionUtil = [GeographicMapDirectionUtil]::getInstance_0()
    }
    [object] jinit_BasicAIProcessor_6($name_l, $geographicMapCellHistory_l, $geographicMapCellPathHistoryInfo_l, $chosenPathList, $angleInfo, $seed) {
        $this.jinit_JObject_0()
        $this.initFields_BasicAIProcessor()
        $this.name = $name_l
        $this.geographicMapCellHistory = $geographicMapCellHistory_l
        $this.geographicMapCellPositionBasicArrayList = $chosenPathList
        $this.geographicMapCellPathHistoryInfo = $geographicMapCellPathHistoryInfo_l
        $this.setName_1($name_l)
        $this.setNewPath_2($geographicMapCellHistory_l, $chosenPathList)
        $this.basicAI = [BasicDirectionAIHelper]::new().jinit_BasicDirectionAIHelper_2($this.getName_0(), $angleInfo)
        return $this
    }
    [void] setNewPath_2($geographicMapCellHistory_l, $chosenPathList) {
        $this.setGeographicMapCellHistory_1($geographicMapCellHistory_l)
        $this.geographicMapCellPositionBasicArrayList = $chosenPathList
        $this.init_0()
    }
    [void] init_0() {
        $this.geographicMapCellPathHistoryInfo = [GeographicMapCellPathHistoryInfo]::new().jinit_GeographicMapCellPathHistoryInfo_0()
        $this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1($this.geographicMapCellPositionBasicArrayList.get_1([JR]::i32($this.geographicMapCellPositionBasicArrayList.size_0() - 1)))
        $this.geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition_1($this.geographicMapCellPositionBasicArrayList.get_1([JR]::i32($this.geographicMapCellPositionBasicArrayList.size_0() - 1)))
        $this.update_0()
    }
    [object] goTowardNextChosenOnPathPosition_1($currentGeographicMapCellPosition) {
        $keyDirection = [JR]::i32(-1)
        $goToGeographicMapCellPosition = $this.geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition_0()
        $geographicMapDirectionData = $this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2($currentGeographicMapCellPosition, $goToGeographicMapCellPosition)
        if (([JR]::eq($geographicMapDirectionData, [DirectionFactory]::getInstance_0().NOT_BORDERED_WITH))) {
            $geographicMapDirectionData = $this.geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition_2($currentGeographicMapCellPosition, $goToGeographicMapCellPosition)
        }
        $keyDirection = $this.basicAI.getAIKeyPressedFromDirection_1($geographicMapDirectionData)
        return $keyDirection
        return $null
    }
    [void] update_0() {
        $this.geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition_1($this.getGeographicMapCellHistory_0().getFirstUnvisited_0())
        $this.geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition_1($this.geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition_0())
    }
    [object] processAI_2($myManager, $currentGeographicMapCellPosition) {
        $keyDirection = [JR]::i32(-1)
        if ($this.geographicMapCellPositionBasicArrayList.contains_1($currentGeographicMapCellPosition)) {
            $this.update_0()
            $keyDirection = $this.goTowardNextChosenOnPathPosition_1($currentGeographicMapCellPosition)
            $this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1($currentGeographicMapCellPosition)
        } else {
            $keyDirection = $this.goTowardNextChosenOnPathPosition_1($currentGeographicMapCellPosition)
        }
        return $keyDirection
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] getGeographicMapCellPathHistoryInfo_0() {
        return $this.geographicMapCellPathHistoryInfo
        return $null
    }
    [void] setGeographicMapCellPathHistoryInfo_1($geographicMapCellPathHistoryInfo_l) {
        $this.geographicMapCellPathHistoryInfo = $geographicMapCellPathHistoryInfo_l
    }
    [object] getGeographicMapCellHistory_0() {
        return $this.geographicMapCellHistory
        return $null
    }
    [void] setGeographicMapCellHistory_1($geographicMapCellHistory_l) {
        $this.geographicMapCellHistory = $geographicMapCellHistory_l
    }
}


