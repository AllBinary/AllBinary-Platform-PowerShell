# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButton : Paintable {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $touchButtonInput = $null
    [object] $animationInterface = $null
    [object] $hintAnimationInterface = $null
    [object] $rawRectangle = $null
    [object] $xBorder = 0
    [object] $yBorder = 0
    [object] $rectangleP = $null
    [object] $cellPositionP = $null
    [object] $animationX = 0
    [object] $animationY = 0
    [object] $hintAnimationY = 0

    [void] initFields_TouchButton() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.rectangleP = [RectangleFactory]::SINGLETON
    }
    static [object] createButton_6($touchButtonInput_l, $touchButtonResource, $rawRectangle_l, $cellPosition, $xBorder_l, $yBorder_l) {
        return [TouchButton]::new().jinit_TouchButton_7($touchButtonInput_l, [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1($touchButtonResource.RESOURCE).getInstance_1(0), [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1($touchButtonResource.HINT).getInstance_1(0), $rawRectangle_l, $cellPosition, $xBorder_l, $yBorder_l)
        return $null
    }
    [object] jinit_TouchButton_7($touchButtonInput_l, $animationInterface_l, $hintAnimationInterface_l, $rawRectangle_l, $cellPosition, $xBorder_l, $yBorder_l) {
        $this.jinit_Paintable_0()
        $this.initFields_TouchButton()
        $this.touchButtonInput = $touchButtonInput_l
        $this.animationInterface = $animationInterface_l
        $this.hintAnimationInterface = $hintAnimationInterface_l
        $this.rawRectangle = $rawRectangle_l
        $this.cellPositionP = $cellPosition
        $this.xBorder = $xBorder_l
        $this.yBorder = $yBorder_l
        $this.updateRectangle_0()
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Created: ').append_1($this.toString_0()).toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [void] paintHint_1($graphics) {
        $this.hintAnimationInterface.paintXY_3($graphics, $this.animationX, $this.hintAnimationY)
    }
    [void] paint_1($graphics) {
        $this.animationInterface.paintXY_3($graphics, $this.animationX, $this.animationY)
    }
    [void] updateRectangle_0() {
        try {
            $pointFactory = [PointFactory]::getInstance_0()
            $x = [JR]::imul($this.rawRectangle.getWidth_0(), $this.cellPositionP.getColumn_0())
            $y = [JR]::imul($this.rawRectangle.getHeight_0(), $this.cellPositionP.getRow_0())
            $this.rectangleP = [Rectangle]::new().jinit_Rectangle_3($pointFactory.createXY_2([JR]::i32($x + $this.xBorder), [JR]::i32($y + $this.yBorder)), $this.rawRectangle.getWidth_0(), $this.rawRectangle.getHeight_0())
            $point = $this.rectangleP.getPoint_0()
            $this.animationX = $point.getX_0()
            $this.animationY = $point.getY_0()
            $this.hintAnimationY = [JR]::i32($this.animationY - 32)
        } catch {
            $jcaughtN70195 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70195, [Exception])) {
                $e = $jcaughtN70195
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'updateRectangle', $e)
            } else {
                throw $jcaughtN70195
            }
        }
    }
    [object] getCellPosition_0() {
        return $this.cellPositionP
        return $null
    }
    [object] getRectangle_0() {
        return $this.rectangleP
        return $null
    }
    [object] getTouchButtonInput_0() {
        return $this.touchButtonInput
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $stringBuffer.append_1('TouchButton: ')
        $stringBuffer.append_1($stringUtil.toString_1($this.getRectangle_0()))
        $stringBuffer.append_1(' CellPosition: ')
        $stringBuffer.append_1($stringUtil.toString_1($this.cellPositionP))
        $stringBuffer.append_1(' xBorder: ')
        $stringBuffer.appendint_1($this.xBorder)
        $stringBuffer.append_1(' yBorder: ')
        $stringBuffer.appendint_1($this.yBorder)
        return $stringBuffer.toString_0()
        return $null
    }
}


