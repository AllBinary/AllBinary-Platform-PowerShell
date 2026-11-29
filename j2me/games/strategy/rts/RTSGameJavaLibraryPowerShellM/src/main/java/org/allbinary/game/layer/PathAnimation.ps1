# Generated Code Do Not Modify
# package org.allbinary.game.layer

class PathAnimation : Animation {
    [object] $logUtil = $null
    [object] $linePathAnimation = $null
    [object] $pathFindingLayer = $null
    [object] $allBinaryGameLayerManagerP = $null
    [object] $startColor = $null
    [object] $middleColor = $null
    [object] $endColor = $null

    [void] initFields_PathAnimation() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.allBinaryGameLayerManagerP = [AllBinaryGameLayerManager]::getNullInstance_0()
        $this.startColor = [BasicColorFactory]::getInstance_0().RED
        $this.middleColor = [BasicColorFactory]::getInstance_0().BLUE
        $this.endColor = [BasicColorFactory]::getInstance_0().GREEN
    }
    [object] jinit_PathAnimation_2($pathFindingLayer_l, $linePathAnimation_l) {
        $this.jinit_Animation_0()
        $this.initFields_PathAnimation()
        $this.pathFindingLayer = $pathFindingLayer_l
        $this.linePathAnimation = $linePathAnimation_l
        return $this
    }
    [void] setAllBinaryGameLayerManager_1($allBinaryGameLayerManager) {
        $this.allBinaryGameLayerManagerP = $allBinaryGameLayerManager
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        try {
            $waypointBehaviorBase = $this.pathFindingLayer.getWaypointBehavior_0()
            if ((-not [JR]::isNull($waypointBehaviorBase))) {
                $geographicMapCellHistory = $waypointBehaviorBase.getCurrentGeographicMapCellHistory_0()
                $list = $geographicMapCellHistory.getTracked_0()
                $size = $list.size_0()
                if (($size -gt 0)) {
                    $geographicMapCompositeInterface = $this.allBinaryGameLayerManagerP
                    $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
                    $tiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
                    $geographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    $nextPoint = $null
                    $point = $null
                    $start = [JR]::i32($size - 2)
                    $index = 0
                    for (; ($index -lt [JR]::i32($size - 1)); $index++) {
                        if (($index -eq $start)) {
                            $this.setBasicColorP_1($this.startColor)
                            $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
                        } elseif ($geographicMapCellHistory.isVisited_1($geographicMapCellPosition)) {
                            $this.setBasicColorP_1($this.endColor)
                            $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
                        } else {
                            $this.setBasicColorP_1($this.middleColor)
                            $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
                        }
                        $geographicMapCellPosition = $list.get_1($index)
                        $point = $geographicMapCellPosition.getMidPoint_0()
                        $geographicMapCellPosition = $list.get_1([JR]::i32($index + 1))
                        $nextPoint = $geographicMapCellPosition.getMidPoint_0()
                        $this.linePathAnimation.paint_4($graphics, $point, $nextPoint, $tiledLayer)
                    }
                }
            }
        } catch {
            $jcaughtN76353 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76353, [Exception])) {
                $e = $jcaughtN76353
            $this.logUtil.putF_3('Cleared Target', $this, [CanvasStrings]::getInstance_0().PAINT)
            } else {
                throw $jcaughtN76353
            }
        }
    }
}


