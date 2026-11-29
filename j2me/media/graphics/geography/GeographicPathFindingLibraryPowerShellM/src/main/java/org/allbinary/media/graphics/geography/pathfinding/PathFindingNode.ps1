# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathFindingNode : JObject {
    [object] $parent = $null
    [object] $geographicMapCellPosition = $null

    [void] initFields_PathFindingNode() {
        $this.parent = [NullUtil]::getInstance_0().NULL_OBJECT
        $this.geographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    [object] jinit_PathFindingNode_2($parent_l, $geographicMapCellPosition_l) {
        $this.jinit_JObject_0()
        $this.initFields_PathFindingNode()
        $this.parent = $parent_l
        $this.setGeographicMapCellPositionP_1($geographicMapCellPosition_l)
        if (([JR]::eq($this.geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No GeographicMapCellPosition'))
        }
        return $this
    }
    [object] getParentP_0() {
        return $this.parent
        return $null
    }
    [void] setGeographicMapCellPositionP_1($geographicMapCellPosition_l) {
        $this.geographicMapCellPosition = $geographicMapCellPosition_l
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([JR]::getClass($this).getName_0())
        $stringBuffer.append_1([CommonLabels]::getInstance_0().COLON_SEP)
        $stringBuffer.append_1(' Path: ')
        $stringBuffer.append_1($this.geographicMapCellPosition.toString_0())
        $pathFindingNode = $this.getParentP_0()
        while ((-not [JR]::isNull($pathFindingNode))) {
            $stringBuffer.append_1($pathFindingNode.geographicMapCellPosition.toString_0())
            $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
            $pathFindingNode = $pathFindingNode.getParentP_0()
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


