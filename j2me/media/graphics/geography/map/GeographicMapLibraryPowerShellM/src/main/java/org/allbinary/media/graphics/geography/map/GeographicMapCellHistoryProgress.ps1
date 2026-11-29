# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class GeographicMapCellHistoryProgress : GeographicMapCellHistoryProgressBase {
    [object] $totalVisitedArray = $null
    [object] $geographicMapCellHistoryArray = $null

    [void] initFields_GeographicMapCellHistoryProgress() {
        $this.totalVisitedArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY
        $this.geographicMapCellHistoryArray = [GeographicMapCellHistory]::NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
    }
    [object] jinit_GeographicMapCellHistoryProgress_1($geographicMapCellHistoryArray_l) {
        $this.jinit_GeographicMapCellHistoryProgressBase_0()
        $this.initFields_GeographicMapCellHistoryProgress()
        $this.geographicMapCellHistoryArray = $geographicMapCellHistoryArray_l
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.totalVisitedArray = [int[]]::new($this.geographicMapCellHistoryArray.Length)
    }
    [object] isAnyProgress_0() {
        $isProgressing = $false
        $size = $this.geographicMapCellHistoryArray.Length
        $currentTotalVisited = 0
        $totalVisited = 0
        $index = 0
        for (; ($index -lt $size); $index++) {
            $totalVisited = $this.geographicMapCellHistoryArray[$index].getTotalVisited_0()
            $currentTotalVisited = $this.totalVisitedArray[$index]
            if (($currentTotalVisited -lt $totalVisited)) {
                $isProgressing = $true
                $this.totalVisitedArray[$index] = $totalVisited
            }
        }
        return $isProgressing
        return $null
    }
}


