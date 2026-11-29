# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class ScrollCurrentSelectionForm : ScrollSelectionForm {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $moveForSmallScreen = $false
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $processor = $null
    [object] $preItemIndexDx = $null
    [object] $dx = 0
    [object] $dy = 0
    [object] $maxWidth = 0

    [void] initFields_ScrollCurrentSelectionForm() {
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.processor = [Processor]::getInstance_0()
        $this.preItemIndexDx = [ItemIndexDx]::getInstance_0()
        $this.maxWidth = 0
    }
    [object] jinit_ScrollCurrentSelectionForm_8($title, $items, $formPaintableFactory, $border_l, $adjustedExtraBorder_l, $moveForSmallScreen_l, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ScrollSelectionForm_7($title, $items, $formPaintableFactory, $border_l, $adjustedExtraBorder_l, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_ScrollCurrentSelectionForm()
        $this.moveForSmallScreen = $moveForSmallScreen_l
        return $this
    }
    [void] init_2($rectangle_l, $formType_l) {
        ([ScrollSelectionForm]$this).init_2($rectangle_l, $formType_l)
        $formTypeFactory = [FormTypeFactory]::getInstance_0()
        if (([JR]::eq($formType_l, $formTypeFactory.TEMP_HORIZONTAL_FORM))) {
            $this.processor = [TempHorizontalFormProcessor]::new().jinit_TempHorizontalFormProcessor_1($this)
            $this.preItemIndexDx = [TempHorizontalItemIndexDx]::new().jinit_TempHorizontalItemIndexDx_1($this)
        } elseif (([JR]::eq($formType_l, $formTypeFactory.HORIZONTAL_FORM))) {
            $this.processor = [HorizontalFormProcessor]::new().jinit_HorizontalFormProcessor_1($this)
            $this.preItemIndexDx = [HorizontalItemIndexDx]::new().jinit_HorizontalItemIndexDx_1($this)
        } elseif (([JR]::eq($formType_l, $formTypeFactory.VERTICAL_CENTER_FORM))) {
            $this.processor = [VerticalFormProcessor]::new().jinit_VerticalFormProcessor_1($this)
            $this.preItemIndexDx = [VerticalItemIndexDx]::new().jinit_VerticalItemIndexDx_1($this)
        } elseif (([JR]::eq($formType_l, $formTypeFactory.NULL_FORM_TYPE))) {
        } else {
            $this.logUtil.putF_3($formTypeFactory.UNK, $this, $this.commonStrings.INIT)
        }
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [void] updateMeasurement_1($graphics) {
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] processTempHorizontalForm_0() {
        $this.dx = (($this.x - 30) + (([int]$this.rectangle.getWidth_0() -shr 1)))
        $this.dy = $this.y
    }
    [void] processHorizontalForm_0() {
        $size = $this.size_0()
        $totalWidth = 0
        $item = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item = $this.get_1($index)
            $totalWidth = [JR]::i32($totalWidth + ($item.getMinimumWidth_0() + $this.border))
        }
        $this.dx = (($this.x + (([int]$this.rectangle.getWidth_0() -shr 1))) - (([int]$totalWidth -shr 1)))
        $this.dy = ($this.y + (([int]$this.rectangle.getHeight_0() -shr 1)))
        if ($this.moveForSmallScreen) {
            $maxTitleHeight = 175
            if (($this.dy -lt $maxTitleHeight)) {
                $this.dy = $maxTitleHeight
            }
        }
    }
    [void] processVerticalForm_0() {
        $totalHeight = 0
        $size = $this.size_0()
        $item2 = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $item2 = $this.get_1($index)
            if (($this.maxWidth -lt $item2.getMinimumWidth_0())) {
                $this.maxWidth = $item2.getMinimumWidth_0()
            }
            $totalHeight = [JR]::i32($totalHeight + ($item2.getMinimumHeight_0() + $this.border))
        }
        $this.dx = ([JR]::idiv(([JR]::i32($this.rectangle.getWidth_0() - $this.maxWidth)), 2))
        if (($this.size_0() -gt 0)) {
            $this.dy = ($this.y + ([JR]::idiv(([JR]::i32($this.rectangle.getHeight_0() - $totalHeight)), 2)))
            if ($this.moveForSmallScreen) {
                $maxTitleHeight = 175
                if (($this.dy -lt $maxTitleHeight)) {
                    $this.dy = $maxTitleHeight
                }
            }
        } else {
            $this.dy = $this.y
        }
    }
    [object] getXTempHorizontalForm_4($index, $item, $dx_l, $dy_l) {
        return $this.getDiffX_1($item)
        return $null
    }
    [object] getXHorizontalForm_4($index, $item, $dx_l, $dy_l) {
        return 0
        return $null
    }
    [object] getXVerticalForm_4($index, $item, $dx_l, $dy_l) {
        return ($this.getDiffX_1($item) + $this.halfBorder)
        return $null
    }
    [object] getDiffX_1($item) {
        return (([int]([JR]::i32($this.maxWidth - $item.getMinimumWidth_0())) -shr 1))
        return $null
    }
    [object] getDx_0() {
        return $this.dx
        return $null
    }
    [object] getDy_0() {
        return $this.dy
        return $null
    }
    [void] paint_1($graphics) {
        try {
            $this.processor.process_0()
            $delta = 0
            $deltaX = $this.getDx_0()
            $deltaY = $this.getDy_0()
            $size = $this.size_0()
            $formTypeFactory = [FormTypeFactory]::getInstance_0()
            $item = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $item = $this.get_1($index)
                $diffX = $this.preItemIndexDx.getDx_4($index, $item, $this.dx, $this.dy)
                if (($index -eq $this.getSelectedIndex_0())) {
                    $delta = $this.paintItem_5($graphics, $index, $item, [JR]::i32($deltaX + $diffX), $deltaY)
                    $this.paintable.paint_4($graphics, $index, [JR]::i32($deltaX + $diffX), $deltaY)
                } else {
                    $delta = $this.paintUnselectedItem_5($graphics, $index, $item, [JR]::i32($deltaX + $diffX), $deltaY)
                    $this.paintable.paint_4($graphics, $index, [JR]::i32($deltaX + $diffX), $deltaY)
                }
                if (([JR]::eq($this.formType, $formTypeFactory.TEMP_HORIZONTAL_FORM))) {
                } elseif (([JR]::eq($this.formType, $formTypeFactory.HORIZONTAL_FORM))) {
                    $deltaX = $delta
                } elseif (([JR]::eq($this.formType, $formTypeFactory.VERTICAL_CENTER_FORM))) {
                    $deltaY = $delta
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1($formTypeFactory.UNK))
                }
            }
        } catch {
            $jcaughtN76853 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76853, [Exception])) {
                $e = $jcaughtN76853
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.canvasStrings.PAINT, $e)
            } else {
                throw $jcaughtN76853
            }
        }
    }
}


