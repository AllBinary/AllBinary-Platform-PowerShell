# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class BasePathFindingInfoFactory : JObject {
    [object] $logUtil = $null

    [void] initFields_BasePathFindingInfoFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_BasePathFindingInfoFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasePathFindingInfoFactory()
        return $this
    }
    [void] init_3($geographicMapInterface, $pathFindingInfo, $mapArray) {
        
        $geographicMapInterface.getGeographicMapCellPositionFactory_0().visit_1([BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor]::new().jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4($this, $geographicMapInterface, $pathFindingInfo, $mapArray))
    }
    [void] addStartPathFindingNode_2($pathFindingInfo, $startGeographicMapCellPosition) {
        $pathFindingInfo.addStartPathFindingNode_1([PathFindingNode]::new().jinit_PathFindingNode_2([NullUtil]::getInstance_0().NULL_OBJECT, $startGeographicMapCellPosition))
    }
    [void] addEndPathFindingNode_2($pathFindingInfo, $endGeographicMapCellPosition) {
        $pathFindingInfo.addEndPathFindingNode_1([PathFindingNode]::new().jinit_PathFindingNode_2([NullUtil]::getInstance_0().NULL_OBJECT, $endGeographicMapCellPosition))
    }
    [object] getInstancePathFindingInfo_2($geographicMapInterface, $graphArray) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}

class BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor : JObject {
    static [string] $jinterfaces = ' GeographicMapCellPositionFactoryInitVisitorInterface '
    [object] $startLineId = 0
    [object] $finishLineId = 0
    [object] $pathFindingInfoFactory = $null
    [object] $geographicMapInterface = $null
    [object] $pathFindingInfo = $null
    [object] $mapArray = $null

    [void] initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor() {
    }
            [object] jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4($pathFindingInfoFactory_l, $geographicMapInterface_l, $pathFindingInfo_l, $mapArray_l) {
                $this.jinit_JObject_0()
                $this.initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor()
                $this.pathFindingInfoFactory = $pathFindingInfoFactory_l
                $this.geographicMapInterface = $geographicMapInterface_l
                $this.pathFindingInfo = $pathFindingInfo_l
                $this.mapArray = $mapArray_l
                $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface_l.getGeographicMapCellTypeFactory_0()
                $this.startLineId = $raceTrackGeographicMapCellTypeFactory.getStartType_0()
                $this.finishLineId = $raceTrackGeographicMapCellTypeFactory.getEndType_0()
                return $this
            }
            [void] visit_2($tiledLayer, $cellPosition) {
                $row = $cellPosition.getRow_0()
                $column = $cellPosition.getColumn_0()
                try {
                    $cellTypeId = $this.mapArray[$row][$column]
                    $geographicCellType = $this.geographicMapInterface.getCellTypeFromMapCellTypeInt_1($cellTypeId)
                    if (($geographicCellType -eq $this.startLineId)) {
                        $this.pathFindingInfoFactory.addStartPathFindingNode_2($this.pathFindingInfo, $cellPosition)
                    }
                    if (($geographicCellType -eq $this.finishLineId)) {
                        if (($geographicCellType -eq $this.startLineId)) {
                            $this.pathFindingInfoFactory.addEndPathFindingNode_2($this.pathFindingInfo, $this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0().getInstance_7($this.geographicMapInterface, $cellPosition.getColumn_0(), $cellPosition.getRow_0(), $tiledLayer.getColumns_0(), $tiledLayer.getRows_0(), $tiledLayer.getCellWidth_0(), $tiledLayer.getCellHeight_0()))
                        } else {
                            $this.pathFindingInfoFactory.addEndPathFindingNode_2($this.pathFindingInfo, $cellPosition)
                        }
                    }
                    $raceTrackGeographicMapCellTypeFactory = $this.geographicMapInterface.getGeographicMapCellTypeFactory_0()
                    $geographicMapCellTypeFactory = [GeographicMapCellTypeFactory]::getInstance_0()
                    if ($raceTrackGeographicMapCellTypeFactory.isPath_1($geographicMapCellTypeFactory.get_1($geographicCellType))) {
                        [RaceTrackRoadsGeographicMapCellHistoryFactory]::getInstance_0().track_1($cellPosition)
                    } else {
                    }
                } catch {
                    $jcaughtN71384 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN71384, [Exception])) {
                        $e = $jcaughtN71384
                    $commonSeps = [CommonSeps]::getInstance_0()
                    $this.pathFindingInfoFactory.logUtil.put_4([StringMaker]::new().jinit_StringMaker_0().append_1($commonSeps.BRACKET_OPEN).appendint_1($row).append_1($commonSeps.BRACKET_CLOSE).append_1($commonSeps.BRACKET_OPEN).appendint_1($column).append_1('] in [').appendint_1($this.mapArray.Length).append_1($commonSeps.BRACKET_CLOSE).append_1($commonSeps.BRACKET_OPEN).appendint_1($this.mapArray[0].Length).append_1($commonSeps.BRACKET_CLOSE).toString_0(), $this, 'visit', $e)
                    throw [JR]::throwable($e)
                    } else {
                        throw $jcaughtN71384
                    }
                }
            }
}


