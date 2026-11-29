# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class ARectangleFilledAnimation : RectangleFilledAnimation {
    [object] $x = 0
    [object] $y = 0

    [void] initFields_ARectangleFilledAnimation() {
    }
    [object] jinit_ARectangleFilledAnimation_0() {
        $this.jinit_RectangleFilledAnimation_3(0, 0, [BasicColorFactory]::getInstance_0().BLACK)
        $this.initFields_ARectangleFilledAnimation()
        return $this
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $unusedX, $unusedY) {
        ([RectangleFilledAnimation]$this).paintXY_3($graphics, $this.x, $this.y)
    }
}


