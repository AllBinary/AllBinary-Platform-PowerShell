# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class SelectableTextItem : ABTextItem {

    [void] initFields_SelectableTextItem() {
    }
    [object] jinit_SelectableTextItem_5($label, $layout_l, $altText, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ABTextItem_5($label, $layout_l, $altText, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_SelectableTextItem()
        return $this
    }
    [object] isFocusable_0() {
        return $true
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.myFontProcessor.process_1($graphics)
        $stringComponent = $this.getLabelStringComponent_0()
        if ((-not [JR]::isNull($stringComponent))) {
            $graphics.setColor_1($stringComponent.getForegroundBasicColor_0().intValue_0())
        }
        $graphics.drawString_4($this.getLabel_0(), [JR]::i32($x + 2), $y, 0)
    }
}


