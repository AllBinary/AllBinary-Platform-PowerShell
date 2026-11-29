# Generated Code Do Not Modify
# package org.allbinary.graphics

class Line : JObject {
    [object] $p1 = $null
    [object] $p2 = $null
    [object] $deltaX = 0.0
    [object] $deltaY = 0.0

    [void] initFields_Line() {
    }
    [object] jinit_Line_2($p1_l, $p2_l) {
        $this.jinit_JObject_0()
        $this.initFields_Line()
        $this.p1 = [PointFactory]::getInstance_0().ZERO_ZERO
        $this.p2 = $this.p1
        $this.setP1_1($p1_l)
        $this.setP2_1($p2_l)
        return $this
    }
    [object] getGradient_0() {
        return ($this.getDeltaY_0() / $this.getDeltaX_0())
        return $null
    }
    [void] update_0() {
        $this.deltaX = ([double]($this.getP1_0().getX_0()) - [double]($this.getP2_0().getX_0()))
        $this.deltaY = ([double]($this.getP1_0().getY_0()) - [double]($this.getP2_0().getY_0()))
    }
    [object] getDeltaX_0() {
        return $this.deltaX
        return $null
    }
    [object] getDeltaY_0() {
        return $this.deltaY
        return $null
    }
    [object] getP1_0() {
        return $this.p1
        return $null
    }
    [object] getP2_0() {
        return $this.p2
        return $null
    }
    [void] setP1_1($p1_l) {
        $this.p1 = $p1_l
        $this.update_0()
    }
    [void] setP2_1($p2_l) {
        $this.p2 = $p2_l
        $this.update_0()
    }
}


