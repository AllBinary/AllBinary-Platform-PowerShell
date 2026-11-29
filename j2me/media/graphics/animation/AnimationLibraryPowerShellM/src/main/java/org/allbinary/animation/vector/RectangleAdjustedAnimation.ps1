# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class RectangleAdjustedAnimation : Animation {
    static [string] $jinterfaces = ' ColorCompositeInterface '
    [object] $width = 0
    [object] $height = 0
    [object] $offsetX = 0
    [object] $offsetY = 0

    [void] initFields_RectangleAdjustedAnimation() {
    }
    [object] jinit_RectangleAdjustedAnimation_5($width_l, $height_l, $offsetX_l, $offsetY_l, $basicColor_l) {
        $this.jinit_Animation_0()
        $this.initFields_RectangleAdjustedAnimation()
        $this.width = $width_l
        $this.height = $height_l
        $this.offsetX = $offsetX_l
        $this.offsetY = $offsetY_l
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
        $graphics.drawRect_4([JR]::i32($x + $this.offsetX), [JR]::i32($y + $this.offsetY), $this.width, $this.height)
    }
    [void] setWidth_1($width_l) {
        $this.width = $width_l
    }
    [void] setHeight_1($height_l) {
        $this.height = $height_l
    }
    [void] setOffsetX_1($offsetX_l) {
        $this.offsetX = $offsetX_l
    }
    [void] setOffsetY_1($offsetY_l) {
        $this.offsetY = $offsetY_l
    }
    [object] getBasicColorP_0() {
        return ([Animation]$this).getBasicColorP_0()
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        ([Animation]$this).setBasicColorP_1($basicColor_l)
    }
}


