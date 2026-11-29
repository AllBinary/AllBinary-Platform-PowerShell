# Generated Code Do Not Modify
# package org.allbinary.game.health

class HealthBarTwodAnimation : HealthBarAnimation {

    [void] initFields_HealthBarTwodAnimation() {
    }
    [object] jinit_HealthBarTwodAnimation_2($layerInterface, $location_l) {
        $this.jinit_HealthBarAnimation_2($layerInterface, $location_l)
        $this.initFields_HealthBarTwodAnimation()
        return $this
    }
    [void] paintXY_3($graphics, $x, $y) {
        $ax = $this.allbinaryLayer.getViewPosition_0().getX_0()
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.basicColor, $this.colorP)
        $graphics.fillRect_4($ax, [JR]::i32($this.getY_0() - 1), $this.x2, $this.thickness)
    }
}


