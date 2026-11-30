# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButton : Paintable {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $touchButtonInput = $null
    [object] $animationInterface = $null
    [object] $rawRectangle = $null
    [object] $xBorder = 0
    [object] $yBorder = 0
    [object] $rectangle = $null
    [object] $cellPosition = $null
    [object] $animationX = 0
    [object] $animationY = 0

    [void] initFields_TouchButton() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.rectangle = [RectangleFactory]::SINGLETON
    }
    [object] jinit_TouchButton_6($touchButtonInput_l, $animationInterface_l, $rawRectangle_l, $cellPosition_l, $xBorder_l, $yBorder_l) {
        $this.jinit_Paintable_0()
        $this.initFields_TouchButton()
        $this.touchButtonInput = $touchButtonInput_l
        $this.animationInterface = $animationInterface_l
        $this.rawRectangle = $rawRectangle_l
        $this.cellPosition = $cellPosition_l
        $this.xBorder = $xBorder_l
        $this.yBorder = $yBorder_l
        $this.updateRectangle_0()
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Created: ').append_1($this.toString_0()).toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [void] paint_1($graphics) {
        $this.animationInterface.paintXY_3($graphics, $this.animationX, $this.animationY)
    }
    [void] updateRectangle_0() {
        try {
            $x = [JR]::imul($this.rawRectangle.getWidth_0(), $this.cellPosition.getColumn_0())
            $y = [JR]::imul($this.rawRectangle.getHeight_0(), $this.cellPosition.getRow_0())
            $pointFactory = [PointFactory]::getInstance_0()
            $this.rectangle = [Rectangle]::new().jinit_Rectangle_3($pointFactory.createXY_2([JR]::i32($x + $this.xBorder), [JR]::i32($y + $this.yBorder)), $this.rawRectangle.getWidth_0(), $this.rawRectangle.getHeight_0())
            $point = $this.rectangle.getPoint_0()
            $this.animationX = $point.getX_0()
            $this.animationY = $point.getY_0()
        } catch {
            $jcaughtN69206 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69206, [Exception])) {
                $e = $jcaughtN69206
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'updateRectangle', $e)
            } else {
                throw $jcaughtN69206
            }
        }
    }
    [object] getCellPositionP_0() {
        return $this.cellPosition
        return $null
    }
    [object] getRectangleP_0() {
        return $this.rectangle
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
        $stringBuffer.append_1($stringUtil.toString_1($this.rectangle))
        $stringBuffer.append_1(' CellPosition: ')
        $stringBuffer.append_1($stringUtil.toString_1($this.cellPosition))
        $stringBuffer.append_1(' xBorder: ')
        $stringBuffer.appendint_1($this.xBorder)
        $stringBuffer.append_1(' yBorder: ')
        $stringBuffer.appendint_1($this.yBorder)
        return $stringBuffer.toString_0()
        return $null
    }
}


