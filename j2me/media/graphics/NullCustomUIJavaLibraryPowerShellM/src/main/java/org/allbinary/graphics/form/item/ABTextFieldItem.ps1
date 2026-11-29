# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class ABTextFieldItem : ABTextItem {
    [object] $font = $null

    [void] initFields_ABTextFieldItem() {
    }
    [object] jinit_ABTextFieldItem_10($canvas, $visitor, $label, $value, $maxSize, $layout_l, $altText, $font_l, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ABTextItem_5($label, $layout_l, $altText, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_ABTextFieldItem()
        $this.font = $font_l
        return $this
    }
    [object] getLabel_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [void] setLabel_1($label) {
    }
    [object] getString_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [void] setString_1($string) {
    }
    [void] setFocus_1($state) {
    }
    [object] getFontHeight_0() {
        return $this.font.getHeight_0()
        return $null
    }
    [void] setBackgroundBasicColorP_1($basicColor) {
    }
    [void] setForegroundBasicColorP_1($basicColor) {
    }
}


