# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathGenerator : JObject {
    static [string] $jinterfaces = ' PathGeneratorInterface '
    static [object] $SINGLETON = $null

    static PathGenerator() {
        [PathGenerator]::SINGLETON = [PathGenerator]::new().jinit_PathGenerator_0()
    }

    [void] initFields_PathGenerator() {
    }
    static [object] getInstance_0() {
        return [PathGenerator]::SINGLETON
        return $null
    }
    [object] jinit_PathGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_PathGenerator()
        return $this
    }
    [void] init_2($geographicMapInterface, $totalPaths) {
    }
    [object] getInstanceNoCache_3($geographicMapInterface, $pathFindingInfo, $totalPaths) {
        $geographicMapCellPositionBasicArrayList = $this.create_3($geographicMapInterface, $pathFindingInfo, $totalPaths)
        return $geographicMapCellPositionBasicArrayList
        return $null
    }
    [object] createList_4($geographicMapInterface, $geographicMapCellHistory, $pathFindingInfo, $totalPaths) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] create_3($geographicMapInterface, $pathFindingInfo, $totalPaths) {
        $startPathFindingNodeList = $pathFindingInfo.getStartPathFindingNodeList_0()
        $endPathFindingNodeList = $pathFindingInfo.getEndPathFindingNodeList_0()
        $geographicPathFinderInterface = $pathFindingInfo.getPathFinder_0()
        $geographicMapCellPositionBasicArrayList = $geographicPathFinderInterface.searchTotalPath_3($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths)
        return $geographicMapCellPositionBasicArrayList
        return $null
    }
    [object] createN_4($geographicMapInterface, $pathFindingInfo, $totalPaths, $multipassState) {
        $startPathFindingNodeList = $pathFindingInfo.getStartPathFindingNodeList_0()
        $endPathFindingNodeList = $pathFindingInfo.getEndPathFindingNodeList_0()
        $geographicPathFinderInterface = $pathFindingInfo.getPathFinder_0()
        $geographicMapCellPositionBasicArrayList = $geographicPathFinderInterface.searchTotalPathN_4($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths, $multipassState)
        return $geographicMapCellPositionBasicArrayList
        return $null
    }
    [object] isValid_2($pathList, $geographicMapCellHistory) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


