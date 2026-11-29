# Generated Code Do Not Modify
# package org.allbinary.animation.vector

class AdjustedCircleAnimation : CircleAnimation {
    [object] $xAdjustment = 0
    [object] $yAdjustment = 0

    [void] initFields_AdjustedCircleAnimation() {
    }
    static [object] createAnimation_5($width_l, $height_l, $xAdjustment_l, $yAdjustment_l, $basicColor_l) {
        $adjustedCircleAnimation = [AdjustedCircleAnimation]::new().jinit_AdjustedCircleAnimation_3($width_l, $height_l, $basicColor_l)
        $adjustedCircleAnimation.initXY_2($xAdjustment_l, $yAdjustment_l)
        return $adjustedCircleAnimation
        return $null
    }
    static [object] createW_4($width_l, $height_l, $innerWidth, $basicColor_l) {
        $adjustedCircleAnimation = [AdjustedCircleAnimation]::new().jinit_AdjustedCircleAnimation_3($width_l, $height_l, $basicColor_l)
        $adjustedCircleAnimation.init_1($innerWidth)
        return $adjustedCircleAnimation
        return $null
    }
    [object] jinit_AdjustedCircleAnimation_3($width_l, $height_l, $basicColor_l) {
        $this.jinit_CircleAnimation_3($width_l, $height_l, $basicColor_l)
        $this.initFields_AdjustedCircleAnimation()
        return $this
    }
    [void] initXY_2($xAdjustment_l, $yAdjustment_l) {
        $this.xAdjustment = $xAdjustment_l
        $this.yAdjustment = $yAdjustment_l
    }
    [void] init_1($innerWidth) {
        if ([AndroidUtil]::isAndroid_0()) {
            $widthPortion = ([JR]::idiv(([JR]::imul(([JR]::idiv($innerWidth, 3)), 10)), 7))
            $this.xAdjustment = (-(((([int]$this.width -shr 1)) - $widthPortion)))
            $this.yAdjustment = $this.xAdjustment
        } else {
            $this.xAdjustment = (-(((([int]$this.width -shr 1)) - $innerWidth)))
            $this.yAdjustment = $this.xAdjustment
        }
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
        $graphics.drawArc_6([JR]::i32($x + $this.xAdjustment), [JR]::i32($y + $this.yAdjustment), $this.width, $this.height, 0, $this.TOTAL_ANGLE)
    }
}


