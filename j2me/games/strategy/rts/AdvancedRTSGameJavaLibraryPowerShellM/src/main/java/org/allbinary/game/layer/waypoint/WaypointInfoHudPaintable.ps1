# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

class WaypointInfoHudPaintable : SelectionHudPaintable {
    [object] $keyvalueDrawString = $null
    [object] $rtsLayerP = $null
    [object] $textLine2Y = 0

    [void] initFields_WaypointInfoHudPaintable() {
        $this.rtsLayerP = [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER
    }
    [object] jinit_WaypointInfoHudPaintable_0() {
        $this.jinit_SelectionHudPaintable_0()
        $this.initFields_WaypointInfoHudPaintable()
        $this.keyvalueDrawString = [KeyValueDrawString]::new().jinit_KeyValueDrawString_2('Owner: ', $this.textX)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        ([SelectionHudPaintable]$this).updateMeasurement_1($graphics)
        $font = $graphics.getFont_0()
        $this.textLine2Y = (($this.y + $font.getHeight_0()))
    }
    [void] updateSelectionInfo_0() {
        $rtsLayer = $this.rtsLayerP
        $this.setName_1($rtsLayer.getName_0())
        $this.setAnimationInterface_1($rtsLayer.getVerticleBuildAnimationInterface_0())
        $this.keyvalueDrawString.update_1($rtsLayer.getParentLayer_0().getName_0())
    }
    [void] setRtsLayer_1($rtsLayer) {
        $this.rtsLayerP = $rtsLayer
    }
    [object] getRtsLayer_0() {
        return $this.rtsLayerP
        return $null
    }
    [void] paint_1($graphics) {
        ([SelectionHudPaintable]$this).paint_1($graphics)
        $this.keyvalueDrawString.paint_2($graphics, $this.textLine2Y)
        $this.getAnimationInterface_0().paintXY_3($graphics, $this.imageX, $this.y)
    }
}


