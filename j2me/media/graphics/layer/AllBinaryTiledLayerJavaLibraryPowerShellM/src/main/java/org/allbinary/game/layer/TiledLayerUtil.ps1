# Generated Code Do Not Modify
# package org.allbinary.game.layer

class TiledLayerUtil : JObject {
    static [object] $instance = $null

    static TiledLayerUtil() {
        [TiledLayerUtil]::instance = [TiledLayerUtil]::new().jinit_TiledLayerUtil_0()
    }

    [void] initFields_TiledLayerUtil() {
    }

    [object] jinit_TiledLayerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TiledLayerUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [TiledLayerUtil]::instance
        return $null
    }
    [object] keepOnBorderdMapX_4($terrainTiledLayer, $x, $width, $mapBorderBufferWidth) {
        $newX = $x
        $maxRight = [JR]::i32([JR]::i32($terrainTiledLayer.getWidth_0() - $width) - $mapBorderBufferWidth)
        if (([JR]::i32($x + $width) -gt $maxRight)) {
            $newX = $maxRight
        }
        if (($x -lt $mapBorderBufferWidth)) {
            $newX = $mapBorderBufferWidth
        }
        return $newX
        return $null
    }
    [object] keepOnBorderdMapY_4($terrainTiledLayer, $y, $height, $mapBorderBufferHeight) {
        $newY = $y
        $maxBottom = [JR]::i32([JR]::i32($terrainTiledLayer.getHeight_0() - $height) - $mapBorderBufferHeight)
        if (([JR]::i32($y + $height) -gt $maxBottom)) {
            $newY = $maxBottom
        }
        if (($y -lt $mapBorderBufferHeight)) {
            $newY = $mapBorderBufferHeight
        }
        return $newY
        return $null
    }
    [object] keepOnMapX_3($terrainTiledLayer, $x, $width) {
        $newX = $x
        $maxRight = [JR]::i32($terrainTiledLayer.getWidth_0() - $width)
        if (($x -ge $maxRight)) {
            $newX = $maxRight
        }
        if (($x -lt 0)) {
            $newX = 0
        }
        return $newX
        return $null
    }
    [object] keepOnMapY_3($terrainTiledLayer, $y, $height) {
        $newY = $y
        $maxBottom = [JR]::i32($terrainTiledLayer.getHeight_0() - $height)
        if (($y -ge $maxBottom)) {
            $newY = $maxBottom
        }
        if (($y -lt 0)) {
            $newY = 0
        }
        return $newY
        return $null
    }
}


