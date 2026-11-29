# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

class TopViewCharacterBehavior : JObject {

    [void] initFields_TopViewCharacterBehavior() {
    }

    [object] jinit_TopViewCharacterBehavior_0() {
        $this.jinit_JObject_0()
        $this.initFields_TopViewCharacterBehavior()
        return $this
    }
    [void] terrainEvent_6($layer, $direction, $x, $y, $geographicMapInterfaceArray, $geographicMapCellPosition) {
    }
    [void] terrainMove_4($layer, $geographicMapInterfaceArray, $x, $y) {
    }
    [object] hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray) {
        $size = $geographicMapInterfaceArray.Length
        $basicTopViewGeographicMapCellTypeFactory = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray[$index].getGeographicMapCellTypeFactory_0()
            if ($basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType_1($geographicMapCellTypeArray[$index])) {
                return $true
            }
        }
        return $false
        return $null
    }
}


