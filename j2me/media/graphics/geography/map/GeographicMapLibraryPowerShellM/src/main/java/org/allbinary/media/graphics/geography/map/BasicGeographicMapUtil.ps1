# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class BasicGeographicMapUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static BasicGeographicMapUtil() {
        [BasicGeographicMapUtil]::instance = [BasicGeographicMapUtil]::new().jinit_BasicGeographicMapUtil_0()
    }

    [void] initFields_BasicGeographicMapUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_BasicGeographicMapUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicGeographicMapUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicGeographicMapUtil]::instance
        return $null
    }
    [object] getBorderingRow_2($direction, $oldGeographicMapCellPosition) {
        $LOCATION_CHANGE = 1
        $jswN69721 = $direction
        $jsfN69721 = $false
        $jsdN69721 = -not (($jswN69721 -eq 0) -or ($jswN69721 -eq 1) -or ($jswN69721 -eq 2) -or ($jswN69721 -eq 3))
        do {
        if ($jsfN69721 -or ($jswN69721 -eq 0)) {
            $jsfN69721 = $true
                return $oldGeographicMapCellPosition.getRow_0()
        }
        if ($jsfN69721 -or ($jswN69721 -eq 1)) {
            $jsfN69721 = $true
                return $oldGeographicMapCellPosition.getRow_0()
        }
        if ($jsfN69721 -or ($jswN69721 -eq 2)) {
            $jsfN69721 = $true
                return [JR]::i32($oldGeographicMapCellPosition.getRow_0() + $LOCATION_CHANGE)
        }
        if ($jsfN69721 -or ($jswN69721 -eq 3)) {
            $jsfN69721 = $true
                return [JR]::i32($oldGeographicMapCellPosition.getRow_0() - $LOCATION_CHANGE)
        }
        if ($jsfN69721 -or $jsdN69721) {
            $jsfN69721 = $true
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Only Four Directions'))
        }
        } while ($false)
        return $null
    }
    [object] getBorderingColumn_2($direction, $oldGeographicMapCellPosition) {
        $LOCATION_CHANGE = 1
        $jswN70056 = $direction
        $jsfN70056 = $false
        $jsdN70056 = -not (($jswN70056 -eq 0) -or ($jswN70056 -eq 1) -or ($jswN70056 -eq 2) -or ($jswN70056 -eq 3))
        do {
        if ($jsfN70056 -or ($jswN70056 -eq 0)) {
            $jsfN70056 = $true
                return [JR]::i32($oldGeographicMapCellPosition.getColumn_0() - $LOCATION_CHANGE)
        }
        if ($jsfN70056 -or ($jswN70056 -eq 1)) {
            $jsfN70056 = $true
                return [JR]::i32($oldGeographicMapCellPosition.getColumn_0() + $LOCATION_CHANGE)
        }
        if ($jsfN70056 -or ($jswN70056 -eq 2)) {
            $jsfN70056 = $true
                return $oldGeographicMapCellPosition.getColumn_0()
        }
        if ($jsfN70056 -or ($jswN70056 -eq 3)) {
            $jsfN70056 = $true
                return $oldGeographicMapCellPosition.getColumn_0()
        }
        if ($jsfN70056 -or $jsdN70056) {
            $jsfN70056 = $true
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Only Four Directions'))
        }
        } while ($false)
        return $null
    }
    [object] isSameCellPosition_2($fromGeographicMapCellPosition, $toGeographicMapCellPosition) {
        $fromColumn = $fromGeographicMapCellPosition.getColumn_0()
        $fromRow = $fromGeographicMapCellPosition.getRow_0()
        $goColumn = $toGeographicMapCellPosition.getColumn_0()
        $goRow = $toGeographicMapCellPosition.getRow_0()
        if ((($fromColumn -eq $goColumn) -and ($fromRow -eq $goRow))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] createAllBinaryTiledLayerArray_1($geographicMapInterfaceArray) {
        $tiledLayerArray = [object[]]::new($geographicMapInterfaceArray.Length)
        return $this.getAllBinaryTiledLayerArray_3($geographicMapInterfaceArray, $tiledLayerArray, 0)
        return $null
    }
    [object] getAllBinaryTiledLayerArray_3($geographicMapInterfaceArray, $tiledLayerArray, $startIndex) {
        $geographicMapInterface = $null
        $size = $geographicMapInterfaceArray.Length
        $count = 0
        $index = [JR]::i32($size + $startIndex)
        for (; ((--$index) -ge $startIndex); ) {
            $geographicMapInterface = $geographicMapInterfaceArray[$index]
            $tiledLayerArray[($count++)] = $geographicMapInterface.getAllBinaryTiledLayer_0()
        }
        return $tiledLayerArray
        return $null
    }
    [void] move_3($geographicMapInterfaceArray, $dx, $dy) {
        $geographicMapInterface = $null
        $size = $geographicMapInterfaceArray.Length
        $index = $size
        for (; ((--$index) -ge 0); ) {
            $geographicMapInterface = $geographicMapInterfaceArray[$index]
            $geographicMapInterface.getAllBinaryTiledLayer_0().moveDXY_2($dx, $dy)
        }
    }
    [void] setPosition_3($geographicMapInterfaceArray, $x, $y) {
        $geographicMapInterface = $null
        $size = $geographicMapInterfaceArray.Length
        $index = $size
        for (; ((--$index) -ge 0); ) {
            $geographicMapInterface = $geographicMapInterfaceArray[$index]
            $geographicMapInterface.getAllBinaryTiledLayer_0().setPosition_3($x, $y, $geographicMapInterface.getAllBinaryTiledLayer_0().getZP_0())
        }
    }
}


