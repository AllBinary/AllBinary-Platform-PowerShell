# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class PathFindingInfo : JObject {
    static [string] $jinterfaces = ' PathFindingInfoInterface '
    [object] $pathFinder = $null
    [object] $startPathFindingNodeList = $null
    [object] $endPathFindingNodeList = $null
    [object] $pathFindingNodeCostInfoFactoryInterface = $null
    static [object] $NULL_PATH_FINDING_INFO = $null

    static PathFindingInfo() {
        [PathFindingInfo]::NULL_PATH_FINDING_INFO = [PathFindingInfo]::new().jinit_PathFindingInfo_3([PathFindingNodeCostInfoFactoryBase]::NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0(), [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0())
    }

    [void] initFields_PathFindingInfo() {
        $this.pathFinder = [GeographicPathFinderBase]::NULL_GEOGRAPHIC_PATH_FINDER_BASE
    }
    [object] jinit_PathFindingInfo_3($pathFindingNodeCostInfoFactoryInterface_l, $startPathFindingNodeList_l, $endPathFindingNodeList_l) {
        $this.jinit_JObject_0()
        $this.initFields_PathFindingInfo()
        $this.pathFindingNodeCostInfoFactoryInterface = $pathFindingNodeCostInfoFactoryInterface_l
        $this.startPathFindingNodeList = $startPathFindingNodeList_l
        $this.endPathFindingNodeList = $endPathFindingNodeList_l
        return $this
    }
    [object] getStartPathFindingNodeList_0() {
        return $this.startPathFindingNodeList
        return $null
    }
    [object] getEndPathFindingNodeList_0() {
        return $this.endPathFindingNodeList
        return $null
    }
    [object] getPathFinder_0() {
        return $this.pathFinder
        return $null
    }
    [void] addStartPathFindingNode_1($startPathFindingNode) {
        $this.startPathFindingNodeList.add_1($startPathFindingNode)
    }
    [void] addEndPathFindingNode_1($endPathFindingNode) {
        $this.endPathFindingNodeList.add_1($endPathFindingNode)
    }
    [void] setPathFinder_1($pathFinder_l) {
        $this.pathFinder = $pathFinder_l
    }
    [object] getPathFindingNodeCostInfoFactoryInterface_0() {
        return $this.pathFindingNodeCostInfoFactoryInterface
        return $null
    }
}


