# Generated Code Do Not Modify
# package org.allbinary.game.layer

class TechnologyRTSInterfaceImageItem : ABCustomImageItem {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $rtsInterface = $null
    [object] $primitiveLongUtil = $null
    [object] $LEVEL = $null
    [object] $COST = $null
    [object] $DOLLAR = $null
    [object] $myFontProcessor = $null
    [object] $costString = $null
    [object] $costLength = 0
    [object] $levelString = $null
    [object] $levelLength = 0
    [object] $adjustedCostLabelY = 0
    [object] $adjustedCostX = 0
    [object] $adjustedCostY = 0
    [object] $adjustedLevelX = 0
    [object] $adjustedLevelY = 0

    [void] initFields_TechnologyRTSInterfaceImageItem() {
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1(10000)
        $this.LEVEL = 'Level'
        $this.COST = 'Cost'
        $this.DOLLAR = '$'
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.costString = [CharArrayFactory]::getInstance_0().getZeroCharArray_0()
        $this.levelString = [CharArrayFactory]::getInstance_0().getZeroCharArray_0()
    }
    [object] jinit_TechnologyRTSInterfaceImageItem_6($label, $img, $layout_l, $altText, $basicColor, $rtsInterface_l) {
        $this.jinit_ABCustomImageItem_6($label, $img, $layout_l, $altText, $basicColor, 0)
        $this.initFields_TechnologyRTSInterfaceImageItem()
        $this.rtsInterface = $rtsInterface_l
        $this.update_0()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $fontHeight = $font.getHeight_0()
        $imageHeight = 0
        $image_l = $this.getImage_0()
        if ((-not [JR]::eq($image_l, [NullImage]::NULL_IMAGE))) {
            $imageHeight = $image_l.getHeight_0()
        }
        $this.adjustedCostLabelY = (((-$this.yOffset) + $imageHeight) - ([JR]::imul(3, $fontHeight)))
        $this.adjustedCostY = (((-$this.yOffset) + $imageHeight) - ([JR]::imul(2, $fontHeight)))
        $this.adjustedCostX = [JR]::i32(2 + ([JR]::imul($this.DOLLAR.length_0(), ([JR]::i32($fontHeight - 1)))))
        $this.adjustedLevelY = (((-$this.yOffset) + $imageHeight) - $fontHeight)
        $this.adjustedLevelX = [JR]::i32(2 + ([JR]::imul($this.LEVEL.length_0(), ([JR]::i32($fontHeight - 1)))))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [object] getRtsInterface_0() {
        return $this.rtsInterface
        return $null
    }
    [void] update_0() {
        $this.costString = $this.primitiveLongUtil.getCharArray_1($this.getRtsInterface_0().getUpgradeCost_0())
        $this.levelString = $this.primitiveLongUtil.getCharArray_1($this.getRtsInterface_0().getLevel_0())
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.myFontProcessor.process_1($graphics)
        ([ABCustomImageItem]$this).paintXY_3($graphics, $x, $y)
        $xa = [JR]::i32($x + 2)
        $graphics.drawString_4($this.COST, $xa, [JR]::i32($y + $this.adjustedCostLabelY), 0)
        $graphics.drawString_4($this.DOLLAR, $xa, [JR]::i32($y + $this.adjustedCostY), 0)
        $graphics.drawChars_6($this.costString, 0, $this.costLength, [JR]::i32($x + $this.adjustedCostX), [JR]::i32($y + $this.adjustedCostY), 0)
        $graphics.drawString_4($this.LEVEL, $xa, [JR]::i32($y + $this.adjustedLevelY), 0)
        $graphics.drawChars_6($this.levelString, 0, $this.levelLength, [JR]::i32($x + $this.adjustedLevelX), [JR]::i32($y + $this.adjustedLevelY), 0)
    }
}


