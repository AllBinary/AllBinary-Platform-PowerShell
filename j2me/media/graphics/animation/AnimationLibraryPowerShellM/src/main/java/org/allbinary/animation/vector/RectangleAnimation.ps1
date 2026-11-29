# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class RectangleAnimation : Animation {
    static [string] $jinterfaces = ' ColorCompositeInterface '
    [object] $width = 0
    [object] $height = 0

    [void] initFields_RectangleAnimation() {
    }
    [object] jinit_RectangleAnimation_3($width_l, $height_l, $basicColor_l) {
        $this.jinit_Animation_0()
        $this.initFields_RectangleAnimation()
        $this.width = $width_l
        $this.height = $height_l
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
        $graphics.drawRect_4($x, $y, $this.width, $this.height)
    }
    [void] setWidth_1($width_l) {
        $this.width = $width_l
    }
    [void] setHeight_1($height_l) {
        $this.height = $height_l
    }
    [object] getBasicColorP_0() {
        return ([Animation]$this).getBasicColorP_0()
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        ([Animation]$this).setBasicColorP_1($basicColor_l)
    }
}


