# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement

class AllAnimationsEverywhereTileMapPlacementVisitor : TileMapPlacementVisitor {

    [void] initFields_AllAnimationsEverywhereTileMapPlacementVisitor() {
    }

    [object] jinit_AllAnimationsEverywhereTileMapPlacementVisitor_0() {
        $this.jinit_TileMapPlacementVisitor_0()
        $this.initFields_AllAnimationsEverywhereTileMapPlacementVisitor()
        return $this
    }
    [void] visit_2($lastMap, $mapData) {
        $size = $mapData.Length
        $size2 = [JR]::i32($mapData[0].Length - 7)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $index2 = 0
            for (; ($index2 -lt $size2); $index2 = [JR]::i32($index2 + 7)) {
                $mapData[$index][$index2] = 1
                $mapData[$index][[JR]::i32($index2 + 1)] = 17
                $mapData[$index][[JR]::i32($index2 + 2)] = 33
                $mapData[$index][[JR]::i32($index2 + 3)] = 49
                $mapData[$index][[JR]::i32($index2 + 4)] = 65
                $mapData[$index][[JR]::i32($index2 + 5)] = 81
                $mapData[$index][[JR]::i32($index2 + 6)] = 97
            }
        }
    }
}


