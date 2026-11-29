# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AllBinaryGameLayer : AllBinaryLayer {
    static [string] $jinterfaces = ' ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface '
    [object] $commonStrings = $null
    [object] $basicSetColorUtil = $null
    [object] $RED = $null
    [object] $paintable = $null
    [object] $gameKeyEventList = $null

    [void] initFields_AllBinaryGameLayer() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.RED = [BasicColorFactory]::getInstance_0().RED
        $this.paintable = [AllBinaryGameLayer]::createPaintable_0()
        $this.gameKeyEventList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] createPaintable_0() {
        if ([SWTUtil]::isSWT) {
            return [SWTBlackPaintable]::new().jinit_SWTBlackPaintable_0()
        }
        return [NullPaintable]::getInstance_0()
        return $null
    }
    [object] jinit_AllBinaryGameLayer_3($name_l, $layerInfo, $viewPosition_l) {
        $this.jinit_AllBinaryLayer_3($name_l, $layerInfo, $viewPosition_l)
        $this.initFields_AllBinaryGameLayer()
        return $this
    }
    [void] set_1($gl) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] move_0() {
    }
    [object] getGameKeyEventList_0() {
        return $this.gameKeyEventList
        return $null
    }
    [void] processInput_1($allBinaryLayerManager) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] processTick_1($allBinaryLayerManager) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onViewPositionChangeEvent_0() {
        $this.onChangeEvent_1($this.viewPositionEvent)
    }
    [void] onChangeEvent_1($layerManagerEvent) {
        if ([GameLayerUtil]::isOnScreen_1($this)) {
            $this.setVisible_1($true)
        } else {
            $this.setVisible_1($false)
        }
    }
    [void] paintFirst_1($graphics) {
        $this.paintable.paint_1($graphics)
    }
    [void] paintDebug_1($graphics) {
        $viewPosition_l = $this.getViewPosition_0()
        $viewX = $viewPosition_l.getX_0()
        $viewY = $viewPosition_l.getY_0()
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.RED)
        $graphics.drawRect_4($viewX, $viewY, $this.getWidth_0(), $this.getHeight_0())
    }
    [void] setWidth_1($width_l) {
        ([AllBinaryLayer]$this).setLayerWidth_1($width_l)
        $this.setHalfWidth_1(([int]$width_l -shr 1))
    }
    [void] setHeight_1($height_l) {
        ([AllBinaryLayer]$this).setLayerHeight_1($height_l)
        $this.setHalfHeight_1(([int]$height_l -shr 1))
    }
}


