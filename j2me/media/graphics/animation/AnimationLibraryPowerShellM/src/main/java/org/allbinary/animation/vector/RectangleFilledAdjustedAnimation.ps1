# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class RectangleFilledAdjustedAnimation : RectangleFilledAnimation {
    static [string] $jinterfaces = ' ColorCompositeInterface '
    [object] $offsetX = 0
    [object] $offsetY = 0

    [void] initFields_RectangleFilledAdjustedAnimation() {
    }
    [object] jinit_RectangleFilledAdjustedAnimation_5($width, $height, $offsetX_l, $offsetY_l, $basicColor_l) {
        $this.jinit_RectangleFilledAnimation_3($width, $height, $basicColor_l)
        $this.initFields_RectangleFilledAdjustedAnimation()
        $this.offsetX = $offsetX_l
        $this.offsetY = $offsetY_l
        $this.setBasicColorP_1($basicColor_l)
        return $this
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
        ([RectangleFilledAnimation]$this).paintXY_3($graphics, [JR]::i32($x + $this.offsetX), [JR]::i32($y + $this.offsetY))
    }
    [void] setOffsetX_1($offsetX_l) {
        $this.offsetX = $offsetX_l
    }
    [void] setOffsetY_1($offsetY_l) {
        $this.offsetY = $offsetY_l
    }
    [object] getBasicColorP_0() {
        return ([RectangleFilledAnimation]$this).getBasicColorP_0()
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        ([RectangleFilledAnimation]$this).setBasicColorP_1($basicColor_l)
    }
}


