# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSLayerInfoPaintable : InitUpdatePaintable {
    [object] $initUpdatePaintable = $null

    [void] initFields_RTSLayerInfoPaintable() {
        $this.initUpdatePaintable = [NullInitUpdatePaintable]::getInstance_0()
    }
    [object] jinit_RTSLayerInfoPaintable_0() {
        $this.jinit_InitUpdatePaintable_0()
        $this.initFields_RTSLayerInfoPaintable()
        return $this
    }
    [void] update_0() {
        $this.initUpdatePaintable.update_0()
    }
    [void] paint_1($graphics) {
        $this.initUpdatePaintable.paint_1($graphics)
    }
    [void] updateRTSLayerInfoInit_1($hudPaintable) {
        $this.initUpdatePaintable = $hudPaintable
    }
    [void] updateRTSLayerInfoSelection_1($hudPaintable) {
        $hudPaintable.updateSelectionInfo_0()
        $this.initUpdatePaintable = $hudPaintable
    }
}


