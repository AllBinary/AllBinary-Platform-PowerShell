# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map

class MiniMapLayer : AllBinaryLayer {
    static [string] $jinterfaces = ' GeographicMapCellPositionEventListenerInterface '
    [object] $allBinaryTiledLayer = $null
    [object] $geographicMapCellPositionFactory = $null
    [object] $list = $null
    [object] $basicColorList = $null
    [object] $positionList = $null
    [object] $animationInterface = $null

    [void] initFields_MiniMapLayer() {
    }
    [object] jinit_MiniMapLayer_2($geographicMapInterface, $viewPosition_l) {
        $this.jinit_AllBinaryLayer_3([StringUtil]::getInstance_0().EMPTY_STRING, [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().createXY_2(0, $viewPosition_l.getY_0()), $geographicMapInterface.getAllBinaryTiledLayer_0().getWidth_0(), $geographicMapInterface.getAllBinaryTiledLayer_0().getHeight_0()), $viewPosition_l)
        $this.initFields_MiniMapLayer()
        $this.allBinaryTiledLayer = $geographicMapInterface.getAllBinaryTiledLayer_0()
        $this.geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0()
        $this.animationInterface = [CircleFilledAnimation]::new().jinit_CircleFilledAnimation_3($this.allBinaryTiledLayer.getCellWidth_0(), $this.allBinaryTiledLayer.getCellHeight_0(), [BasicColorFactory]::getInstance_0().WHITE)
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.basicColorList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.positionList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        [GeographicMapCellPositionEventHandler]::getInstance_0().addListener_1($this)
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.allBinaryTiledLayer.setPosition_3($this.x, $this.y, $this.z)
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onRemoveGeographicMapCellPositionEvent_1($geographicMapCellPositionEvent) {
        $colorCompositeInterface = $geographicMapCellPositionEvent.getSource_0()
        $index = $this.list.indexOf_1($colorCompositeInterface)
        if (($index -ge 0)) {
            $this.list.removeAt_1($index)
            $this.basicColorList.removeAt_1($index)
            $this.positionList.removeAt_1($index)
        }
    }
    [void] onGeographicMapCellPositionEvent_1($geographicMapCellPositionEvent) {
        $colorCompositeInterface = $geographicMapCellPositionEvent.getSource_0()
        $layerIndex = [JR]::i32(-1)
        $size = $this.list.size_0()
        $nextColorCompositeInterface = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextColorCompositeInterface = $this.list.get_1($index)
            if (([JR]::eq($nextColorCompositeInterface, $colorCompositeInterface))) {
                $layerIndex = $index
                break
            }
        }
        $geographicMapCellPosition = $this.geographicMapCellPositionFactory.getInstance_1($geographicMapCellPositionEvent.getGeographicMapCellPosition_0())
        $point = $geographicMapCellPosition.getPoint_0()
        if (($layerIndex -eq [JR]::i32(-1))) {
            $this.list.add_1($colorCompositeInterface)
            $basicColor = $colorCompositeInterface.getBasicColorP_0()
            $this.basicColorList.add_1($basicColor)
            $this.positionList.add_1($point)
            $layerIndex = [JR]::i32($this.basicColorList.size_0() - 1)
        } else {
            $this.positionList.set_2($layerIndex, $point)
        }
    }
    [void] paintDots_1($graphics) {
        $localPositionList = $this.positionList
        $localBasicColorList = $this.basicColorList
        $length = $localPositionList.size_0()
        $point = $null
        $basicColor = $null
        $index = $length
        for (; ((--$index) -ge 0); ) {
            $point = $localPositionList.get_1($index)
            $basicColor = $localBasicColorList.get_1($index)
            $graphics.setColor_1($basicColor.intValue_0())
            $this.animationInterface.setBasicColorP_1($basicColor)
            $this.animationInterface.paintXY_3($graphics, ($point.getX_0() + $this.x), ($point.getY_0() + $this.y))
        }
    }
    [void] paint_1($graphics) {
        $this.allBinaryTiledLayer.paint_1($graphics)
        $this.paintDots_1($graphics)
    }
}


