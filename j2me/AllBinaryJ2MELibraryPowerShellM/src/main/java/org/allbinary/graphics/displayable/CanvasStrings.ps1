# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable

class CanvasStrings : JObject {
    [object] $CONSTRUCTOR = $null
    [object] $PAUSE = $null
    [object] $UN_PAUSE = $null
    [object] $SET_FULL_SCREEN_MODE = $null
    [object] $SIZE_CHANGED = $null
    [object] $SCALED_IMAGES = $null
    [object] $PAINT = $null
    [object] $ON_DISPLAY_CHANGE_EVENT = $null
    [object] $UPDATE_MEASUREMENT = $null
    [object] $FD_WIDTH = $null
    [object] $FD_HEIGHT = $null
    [object] $EMPTY_CHILD_NAME_LIST = $null
    [object] $ABOUT = $null
    [object] $OPTIONS = $null
    [object] $FONT_ATLAS = $null
    [object] $OBJ_MODEL = $null
    [object] $MD2_MODEL = $null
    [object] $_PNG = $null
    static [object] $instance = $null

    static CanvasStrings() {
        [CanvasStrings]::instance = [CanvasStrings]::new().jinit_CanvasStrings_0()
    }

    [void] initFields_CanvasStrings() {
        $this.CONSTRUCTOR = 'MyCanvas::MyCanvas'
        $this.PAUSE = 'MyCanvas::pause'
        $this.UN_PAUSE = 'MyCanvas::unPause'
        $this.SET_FULL_SCREEN_MODE = 'setFullScreenMode'
        $this.SIZE_CHANGED = 'sizeChanged'
        $this.SCALED_IMAGES = 'scaledImages'
        $this.PAINT = 'paint'
        $this.ON_DISPLAY_CHANGE_EVENT = 'onDisplayChangeEvent'
        $this.UPDATE_MEASUREMENT = 'updateMeasurement'
        $this.FD_WIDTH = ' font/display width: '
        $this.FD_HEIGHT = ' font/display height: '
        $this.EMPTY_CHILD_NAME_LIST = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        $this.ABOUT = 'About'
        $this.OPTIONS = 'Options'
        $this.FONT_ATLAS = '/font.png'
        $this.OBJ_MODEL = '_obj'
        $this.MD2_MODEL = '_md2'
        $this._PNG = '.png'
    }

    [object] jinit_CanvasStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_CanvasStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [CanvasStrings]::instance
        return $null
    }
}


