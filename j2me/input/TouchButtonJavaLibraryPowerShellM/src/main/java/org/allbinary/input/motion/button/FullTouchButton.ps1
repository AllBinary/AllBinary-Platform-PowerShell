# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class FullTouchButton : TouchButton {

    [void] initFields_FullTouchButton() {
    }
    static [object] createButton_6($touchButtonInput_l, $touchButtonResource, $rawRectangle_l, $cellPosition_l, $xBorder_l, $yBorder_l) {
        return [FullTouchButton]::new().jinit_FullTouchButton_7($touchButtonInput_l, [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1($touchButtonResource.RESOURCE).getInstance_1(0), [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1($touchButtonResource.HINT).getInstance_1(0), $rawRectangle_l, $cellPosition_l, $xBorder_l, $yBorder_l)
        return $null
    }
    [object] jinit_FullTouchButton_7($touchButtonInput_l, $animationInterface_l, $hintAnimationInterface_l, $rawRectangle_l, $cellPosition_l, $xBorder_l, $yBorder_l) {
        $this.jinit_TouchButton_7($touchButtonInput_l, $animationInterface_l, $hintAnimationInterface_l, $rawRectangle_l, $cellPosition_l, $xBorder_l, $yBorder_l)
        $this.initFields_FullTouchButton()
        return $this
    }
    [void] updateRectangle_0() {
        try {
            $pointFactory = [PointFactory]::getInstance_0()
            $x = [JR]::imul($this.rawRectangle.getWidth_0(), $this.cellPositionP.getColumn_0())
            $y = [JR]::imul($this.rawRectangle.getHeight_0(), $this.cellPositionP.getRow_0())
            $this.rectangleP = [Rectangle]::new().jinit_Rectangle_3($pointFactory.createXY_2($x, $y), ($this.rawRectangle.getWidth_0() + ((2 * $this.xBorder))), ($this.rawRectangle.getHeight_0() + ((2 * $this.yBorder))))
            $point = $this.rectangleP.getPoint_0()
            $this.animationX = ($point.getX_0() + $this.xBorder)
            $this.animationY = ($point.getY_0() + $this.yBorder)
            $this.hintAnimationY = ([int]($this.animationY - $this.rectangleP.getHeight_0()) -shr 1)
        } catch {
            $jcaughtN68780 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68780, [Exception])) {
                $e = $jcaughtN68780
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'updateRectangle', $e)
            } else {
                throw $jcaughtN68780
            }
        }
    }
}


