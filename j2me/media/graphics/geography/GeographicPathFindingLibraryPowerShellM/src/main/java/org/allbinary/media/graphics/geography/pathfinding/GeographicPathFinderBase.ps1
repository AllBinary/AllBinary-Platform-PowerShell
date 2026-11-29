# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

class GeographicPathFinderBase : JObject {
    [object] $commonStrings = $null
    static [object] $NULL_GEOGRAPHIC_PATH_FINDER_BASE = $null

    static GeographicPathFinderBase() {
        [GeographicPathFinderBase]::NULL_GEOGRAPHIC_PATH_FINDER_BASE = [GeographicPathFinderBase]::new().jinit_GeographicPathFinderBase_0()
    }

    [void] initFields_GeographicPathFinderBase() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_GeographicPathFinderBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_GeographicPathFinderBase()
        return $this
    }
    [object] searchTotalPath_3($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] searchTotalPathN_4($startPathFindingNodeList, $endPathFindingNodeList, $totalPaths, $multipassState) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


