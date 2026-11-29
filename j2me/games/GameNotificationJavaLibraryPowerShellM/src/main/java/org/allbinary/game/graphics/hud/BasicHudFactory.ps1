# Generated Code Do Not Modify
# package org.allbinary.game.graphics.hud

class BasicHudFactory : JObject {
    [object] $DIRECTION_EXCEPTION = $null
    [object] $VERTICAL = 0
    [object] $HORIZONTAL = 0
    [object] $BOTTOMLEFT = 0
    [object] $BOTTOMRIGHT = 0
    [object] $TOPLEFT = 0
    [object] $TOPRIGHT = 0
    [object] $BOTTOMCENTER = 0
    [object] $TOPCENTER = 0
    [object] $ABSOLUTE = 0
    static [object] $instance = $null

    static BasicHudFactory() {
        [BasicHudFactory]::instance = [BasicHudFactory]::new().jinit_BasicHudFactory_0()
    }

    [void] initFields_BasicHudFactory() {
        $this.DIRECTION_EXCEPTION = 'Only Horizontal Direction is Allowed Currently'
        $this.VERTICAL = 0
        $this.HORIZONTAL = 1
        $this.BOTTOMLEFT = 0
        $this.BOTTOMRIGHT = 1
        $this.TOPLEFT = 2
        $this.TOPRIGHT = 3
        $this.BOTTOMCENTER = 4
        $this.TOPCENTER = 5
        $this.ABSOLUTE = 6
    }
    static [object] getInstance_0() {
        return [BasicHudFactory]::instance
        return $null
    }
    [object] jinit_BasicHudFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicHudFactory()
        return $this
    }
}


