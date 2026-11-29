# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class CircleAnimation : Animation {
    static [string] $jinterfaces = ' ColorCompositeInterface '
    [object] $TOTAL_ANGLE = 0
    [object] $width = 0
    [object] $height = 0

    [void] initFields_CircleAnimation() {
        $this.TOTAL_ANGLE = [JR]::d2i([AngleFactory]::getInstance_0().TOTAL_ANGLE)
    }
    [object] jinit_CircleAnimation_3($width_l, $height_l, $basicColor_l) {
        $this.jinit_Animation_0()
        $this.initFields_CircleAnimation()
        $this.width = $width_l
        $this.height = $height_l
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
        $graphics.drawArc_6($x, $y, $this.width, $this.height, 0, $this.TOTAL_ANGLE)
    }
    [object] getBasicColorP_0() {
        return ([Animation]$this).getBasicColorP_0()
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        ([Animation]$this).setBasicColorP_1($basicColor_l)
    }
}


