# Generated Code Do Not Modify
# package org.allbinary.game.graphics.hud

class HudGraphicsPosition : JObject {
    [object] $anchor = 0
    [object] $point = $null
    static [object] $NULL_HUD_GRAPHICS_POSITION = $null

    static HudGraphicsPosition() {
        [HudGraphicsPosition]::NULL_HUD_GRAPHICS_POSITION = [HudGraphicsPosition]::new().jinit_HudGraphicsPosition_2([PointFactory]::getInstance_0().ZERO_ZERO, 9)
    }

    [void] initFields_HudGraphicsPosition() {
        $this.point = [PointFactory]::getInstance_0().ZERO_ZERO
    }
    [object] jinit_HudGraphicsPosition_2($point_l, $anchor_l) {
        $this.jinit_JObject_0()
        $this.initFields_HudGraphicsPosition()
        $this.setAnchor_1($anchor_l)
        $this.setPoint_1($point_l)
        return $this
    }
    [object] getAnchor_0() {
        return $this.anchor
        return $null
    }
    [void] setAnchor_1($anchor_l) {
        $this.anchor = $anchor_l
    }
    [object] getPoint_0() {
        return $this.point
        return $null
    }
    [void] setPoint_1($point_l) {
        $this.point = $point_l
    }
}


