# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class CommandCurrentSelectionForm : ScrollCurrentSelectionForm {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $selectedAnimationArray = $null
    [object] $unSelectedAnimationArray = $null

    [void] initFields_CommandCurrentSelectionForm() {
        $this.selectedAnimationArray = [object[]]::new(16)
        $this.unSelectedAnimationArray = [object[]]::new(16)
    }
    [object] jinit_CommandCurrentSelectionForm_6($title, $items, $border_l, $moveForSmallScreen_l, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ScrollCurrentSelectionForm_8($title, $items, [ItemPaintableFactory]::getInstance_0(), $border_l, [JR]::i32(-3), $moveForSmallScreen_l, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_CommandCurrentSelectionForm()
        $this.initAnimations_0()
        $this.addAll_1($items)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $this.updateAll_2($graphics, $this.getAllitems_0())
        ([ScrollCurrentSelectionForm]$this).updateMeasurement_1($graphics)
    }
    [void] initAnimations_0() {
        $nullAnimation = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $index = $this.selectedAnimationArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.selectedAnimationArray[$index] = $nullAnimation
        }
        $index = $this.unSelectedAnimationArray.Length
        for (; ((--$index) -ge 0); ) {
            $this.unSelectedAnimationArray[$index] = $nullAnimation
        }
    }
    [void] addAll_1($items) {
        $index = $items.Length
        for (; ((--$index) -ge 0); ) {
            $this.addAt_2($index, $items[$index])
        }
    }
    [void] addAt_2($index, $item) {
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $buttonColor = $basicColorFactory.TRANSPARENT_GREY
        $selectedButtonColor = $basicColorFactory.TRANSPARENT_RED
        $width = $item.getMinimumWidth_0()
        $height = $item.getMinimumHeight_0()
        $adjustedBorder = 3
        $offset = (-(($this.halfBorder + $adjustedBorder)))
        $rectWidth = (($width + $this.border) - $adjustedBorder)
        $rectHeight = (($height + $this.border) - $adjustedBorder)
        if (([J2MEUtil]::isJ2ME_0() -or [J2MEUtil]::isHTML_0())) {
            $this.selectedAnimationArray[$index] = [RectangleAdjustedAnimation]::new().jinit_RectangleAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $selectedButtonColor)
        } else {
            $this.selectedAnimationArray[$index] = [RectangleFilledAdjustedAnimation]::new().jinit_RectangleFilledAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $selectedButtonColor)
        }
        $adjustedBorder = 4
        if (([J2MEUtil]::isJ2ME_0() -or [J2MEUtil]::isHTML_0())) {
            $this.unSelectedAnimationArray[$index] = [RectangleAdjustedAnimation]::new().jinit_RectangleAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $buttonColor)
        } else {
            $this.unSelectedAnimationArray[$index] = [RectangleFilledAdjustedAnimation]::new().jinit_RectangleFilledAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $buttonColor)
        }
    }
    [void] updateAll_2($graphics, $items) {
        $index = $items.Length
        for (; ((--$index) -ge 0); ) {
            $items[$index].preMeasurement_1($graphics)
            $this.updateAt_2($index, $items[$index])
        }
    }
    [void] updateAt_2($index, $item) {
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $buttonColor = $basicColorFactory.TRANSPARENT_GREY
        $selectedButtonColor = $basicColorFactory.TRANSPARENT_RED
        $width = $item.getMinimumWidth_0()
        $height = $item.getMinimumHeight_0()
        $adjustedBorder = 3
        $offset = (-(($this.halfBorder + $adjustedBorder)))
        $rectWidth = (($width + $this.border) - $adjustedBorder)
        $rectHeight = (($height + $this.border) - $adjustedBorder)
        if (([J2MEUtil]::isJ2ME_0() -or [J2MEUtil]::isHTML_0())) {
            $rectangleAdjustedAnimation = $this.selectedAnimationArray[$index]
            $rectangleAdjustedAnimation.setWidth_1($rectWidth)
            $rectangleAdjustedAnimation.setHeight_1($rectHeight)
            $rectangleAdjustedAnimation.setOffsetX_1($offset)
            $rectangleAdjustedAnimation.setOffsetY_1($offset)
            $rectangleAdjustedAnimation.setBasicColorP_1($selectedButtonColor)
        } else {
            $rectangleAdjustedAnimation = $this.selectedAnimationArray[$index]
            $rectangleAdjustedAnimation.setWidth_1($rectWidth)
            $rectangleAdjustedAnimation.setHeight_1($rectHeight)
            $rectangleAdjustedAnimation.setOffsetX_1($offset)
            $rectangleAdjustedAnimation.setOffsetY_1($offset)
            $rectangleAdjustedAnimation.setBasicColorP_1($selectedButtonColor)
        }
        $adjustedBorder = 4
        if (([J2MEUtil]::isJ2ME_0() -or [J2MEUtil]::isHTML_0())) {
            $rectangleAdjustedAnimation = $this.unSelectedAnimationArray[$index]
            $rectangleAdjustedAnimation.setWidth_1($rectWidth)
            $rectangleAdjustedAnimation.setHeight_1($rectHeight)
            $rectangleAdjustedAnimation.setOffsetX_1($offset)
            $rectangleAdjustedAnimation.setOffsetY_1($offset)
            $rectangleAdjustedAnimation.setBasicColorP_1($buttonColor)
        } else {
            $rectangleAdjustedAnimation = $this.unSelectedAnimationArray[$index]
            $rectangleAdjustedAnimation.setWidth_1($rectWidth)
            $rectangleAdjustedAnimation.setHeight_1($rectHeight)
            $rectangleAdjustedAnimation.setOffsetX_1($offset)
            $rectangleAdjustedAnimation.setOffsetY_1($offset)
            $rectangleAdjustedAnimation.setBasicColorP_1($buttonColor)
        }
    }
    [object] getSelectedCommand_0() {
        $index = ([ScrollCurrentSelectionForm]$this).getSelectedIndex_0()
        $commandTextItem = $this.get_1($index)
        return $commandTextItem.getCommand_0()
        return $null
    }
    [object] append_1($item) {
        $result = ([ScrollCurrentSelectionForm]$this).append_1($item)
        $this.addAt_2($result, $item)
        return $result
        return $null
    }
    [void] delete_1($itemNum) {
        ([ScrollCurrentSelectionForm]$this).delete_1($itemNum)
    }
    [void] deleteAll_0() {
        $this.initAnimations_0()
        ([ScrollCurrentSelectionForm]$this).deleteAll_0()
    }
    [void] insert_2($itemNum, $item) {
        ([ScrollCurrentSelectionForm]$this).insert_2($itemNum, $item)
    }
    [void] set_2($itemNum, $item) {
        ([ScrollCurrentSelectionForm]$this).set_2($itemNum, $item)
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        ([ScrollCurrentSelectionForm]$this).paint_1($graphics)
    }
    [object] paintItem_5($graphics, $index, $item, $x_l, $y_l) {
        $this.selectedAnimationArray[$index].paintXY_3($graphics, $x_l, $y_l)
        return ([ScrollCurrentSelectionForm]$this).paintItem_5($graphics, $index, $item, $x_l, $y_l)
        return $null
    }
    [object] paintUnselectedItem_5($graphics, $index, $item, $x_l, $y_l) {
        $this.unSelectedAnimationArray[$index].paintXY_3($graphics, $x_l, $y_l)
        return ([ScrollCurrentSelectionForm]$this).paintUnselectedItem_5($graphics, $index, $item, $x_l, $y_l)
        return $null
    }
}


