# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement

class PropsTileMapPlacementVisitor : TileMapPlacementVisitor {
    [object] $logUtil = $null
    [object] $randomFactory = $null

    [void] initFields_PropsTileMapPlacementVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.randomFactory = [MyRandomFactory]::getInstance_0()
    }

    [object] jinit_PropsTileMapPlacementVisitor_0() {
        $this.jinit_TileMapPlacementVisitor_0()
        $this.initFields_PropsTileMapPlacementVisitor()
        return $this
    }
    [void] visit_2($lastMap, $mapData) {
        $layerIndex = 0
        $tileLayer = ($lastMap.getLayer_1($layerIndex))
        $mapArray = $tileLayer.getMapArray_0()
        $size = $mapData.Length
        $size2 = $mapData[0].Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $index2 = 0
            for (; ($index2 -lt $size2); $index2++) {
                if (([JR]::eq($mapArray[$index][$index2], 14))) {
                } else {
                    $this.visit2_4($mapArray, $mapData, $index, $index2)
                }
                if ((($index % 7) -eq 0)) {
                    if (([JR]::eq($mapArray[$index][$index2], 19))) {
                        $randomInt = $this.randomFactory.getAbsoluteNextIntAllowZero_1(3)
                        if (($randomInt -eq 0)) {
                            $mapData[$index][$index2] = 1
                        } elseif (($randomInt -eq 1)) {
                            $mapData[$index][$index2] = 81
                        } elseif (($randomInt -eq 2)) {
                            $mapData[$index][$index2] = 97
                        }
                    } elseif (([JR]::eq($mapArray[$index][$index2], 17))) {
                        $randomInt = $this.randomFactory.getAbsoluteNextIntAllowZero_1(3)
                        if (($randomInt -eq 0)) {
                            $mapData[$index][$index2] = 17
                        } elseif (($randomInt -eq 1)) {
                            $mapData[$index][$index2] = 81
                        } elseif (($randomInt -eq 2)) {
                            $mapData[$index][$index2] = 97
                        }
                    }
                }
                if ((($index2 % 7) -eq 0)) {
                    if (([JR]::eq($mapArray[$index][$index2], 34))) {
                        $randomInt = $this.randomFactory.getAbsoluteNextIntAllowZero_1(4)
                        if (($randomInt -eq 0)) {
                            $mapData[$index][$index2] = 33
                        } elseif (($randomInt -eq 1)) {
                            $mapData[$index][$index2] = 65
                        } elseif (($randomInt -eq 2)) {
                            $mapData[$index][$index2] = 81
                        } elseif (($randomInt -eq 3)) {
                            $mapData[$index][$index2] = 97
                        }
                    }
                }
            }
        }
    }
    [void] visit2_4($mapArray, $mapData, $index, $index2) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $countX = 0
        $countY = 0
        $index3 = [JR]::i32($index - 1)
        $index4 = [JR]::i32($index2 - 1)
        for (; ($index4 -gt 0); $index4--) {
            $index3--
            if ((($index3 -lt 0) -or ($index4 -lt 0))) {
                return
            }
            if (((-not [JR]::eq($mapArray[$index3][$index4], 14)) -or (-not [JR]::eq($mapData[$index3][$index4], 0)))) {
                if ((($countX -gt 10) -and ($countY -gt 10))) {
                    $index5 = [JR]::i32($index3 + 1)
                    for (; ($index5 -lt [JR]::i32($index - 1)); $index5++) {
                        $index6 = [JR]::i32($index4 + 1)
                        for (; ($index6 -lt [JR]::i32($index2 - 1)); $index6++) {
                            if (((-not [JR]::eq($mapArray[$index5][$index6], 14)) -or (-not [JR]::eq($mapData[$index5][$index6], 0)))) {
                                return
                            }
                        }
                    }
                    $x = [JR]::i32($index - ([JR]::idiv($countX, 2)))
                    $y = [JR]::i32($index2 - ([JR]::idiv($countY, 2)))
                    if ((((($x -ge 0) -and ($y -ge 0)) -and ($x -lt $mapData.Length)) -and ($y -lt $mapData[0].Length))) {
                    }
                }
                return
            }
            $countY++
            $countX++
        }
    }
}


