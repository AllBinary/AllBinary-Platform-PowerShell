# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class RectangleFilledAnimation : Animation {
    static [string] $jinterfaces = ' ColorCompositeInterface '
    [object] $widthP = 0
    [object] $heightP = 0

    [void] initFields_RectangleFilledAnimation() {
    }
    [object] jinit_RectangleFilledAnimation_3($width, $height, $basicColor_l) {
        $this.jinit_Animation_0()
        $this.initFields_RectangleFilledAnimation()
        $this.widthP = $width
        $this.heightP = $height
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
        $graphics.fillRect_4($x, $y, $this.widthP, $this.heightP)
    }
    [void] setWidth_1($width) {
        $this.widthP = $width
    }
    [void] setHeight_1($height) {
        $this.heightP = $height
    }
    [object] getBasicColorP_0() {
        return ([Animation]$this).getBasicColorP_0()
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        ([Animation]$this).setBasicColorP_1($basicColor_l)
    }
}


