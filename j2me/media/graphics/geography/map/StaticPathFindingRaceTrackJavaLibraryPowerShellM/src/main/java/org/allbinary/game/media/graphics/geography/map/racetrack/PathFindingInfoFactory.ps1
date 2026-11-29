# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack

class PathFindingInfoFactory : BasePathFindingInfoFactory {
    static [object] $instance = $null

    static PathFindingInfoFactory() {
        [PathFindingInfoFactory]::instance = [PathFindingInfoFactory]::new().jinit_PathFindingInfoFactory_0()
    }

    [void] initFields_PathFindingInfoFactory() {
    }
    static [object] getInstance_0() {
        return [PathFindingInfoFactory]::instance
        return $null
    }
    [object] jinit_PathFindingInfoFactory_0() {
        $this.jinit_BasePathFindingInfoFactory_0()
        $this.initFields_PathFindingInfoFactory()
        return $this
    }
    [object] getInstancePathFindingInfo_2($geographicMapInterface, $graphArray) {
        $commonStrings = [CommonStrings]::getInstance_0()
        [PreLogUtil]::put_3($commonStrings.START, $this, $commonStrings.GET_INSTANCE)
        $pathFindingInfo = [PathFindingInfo]::new().jinit_PathFindingInfo_3([PathFindingNodeCostInfoFactoryBase]::new().jinit_PathFindingNodeCostInfoFactoryBase_0(), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1), [BasicArrayListS]::new().jinit_BasicArrayListS_1(1))
        [RaceTrackRoadsGeographicMapCellHistoryFactory]::getInstance_0().init_0()
        $this.init_3($geographicMapInterface, $pathFindingInfo, $graphArray)
        return $pathFindingInfo
        return $null
    }
}


