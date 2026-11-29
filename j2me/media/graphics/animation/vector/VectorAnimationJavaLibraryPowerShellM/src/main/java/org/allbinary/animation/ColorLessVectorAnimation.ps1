# Generated Code Do Not Modify
# package org.allbinary.animation

class ColorLessVectorAnimation : VectorAnimation {

    [void] initFields_ColorLessVectorAnimation() {
    }
    [object] jinit_ColorLessVectorAnimation_2($currentPoints_l, $animationBehavior) {
        $this.jinit_VectorAnimation_3($currentPoints_l, [BasicColorFactory]::getInstance_0().WHITE, $animationBehavior)
        $this.initFields_ColorLessVectorAnimation()
        return $this
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.paintVectors_3($graphics, $x, $y)
    }
}


