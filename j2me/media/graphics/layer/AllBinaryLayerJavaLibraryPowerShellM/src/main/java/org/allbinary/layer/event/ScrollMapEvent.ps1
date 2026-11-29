# Generated Code Do Not Modify
# package org.allbinary.layer.event

class ScrollMapEvent : AllBinaryEventObject {
    [object] $dx = 0
    [object] $dy = 0

    [void] initFields_ScrollMapEvent() {
    }
    [object] jinit_ScrollMapEvent_1($anyType) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_ScrollMapEvent()
        return $this
    }
    [void] setDx_1($dx_l) {
        $this.dx = $dx_l
    }
    [object] getDx_0() {
        return $this.dx
        return $null
    }
    [void] setDy_1($dy_l) {
        $this.dy = $dy_l
    }
    [object] getDy_0() {
        return $this.dy
        return $null
    }
    [void] setDxDy_2($dx_l, $dy_l) {
        $this.dx = $dx_l
        $this.dy = $dy_l
    }
}


