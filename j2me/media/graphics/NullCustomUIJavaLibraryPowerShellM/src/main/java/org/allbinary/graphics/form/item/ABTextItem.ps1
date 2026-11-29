# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class ABTextItem : AllBinaryCustomCustomItem {
    static [string] $jinterfaces = ' ABCustomItemInterface '

    [void] initFields_ABTextItem() {
    }
    [object] jinit_ABTextItem_5($label, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_AllBinaryCustomCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_ABTextItem()
        return $this
    }
    [void] keyPressed_1($keyCode) {
    }
    [void] paintUnselected_3($graphics, $x, $y) {
    }
    [object] getLabelStringComponent_0() {
        return [ABStringComponent]::NULL_STRING_COMPONENT
        return $null
    }
    [object] getMinimumWidth_0() {
        return ([AllBinaryCustomCustomItem]$this).getMinimumWidth_0()
        return $null
    }
    [object] getMinimumHeight_0() {
        return ([AllBinaryCustomCustomItem]$this).getMinimumHeight_0()
        return $null
    }
    [object] getLabel_0() {
        return ([AllBinaryCustomCustomItem]$this).getLabel_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([AllBinaryCustomCustomItem]$this).paintXY_3($graphics, $x, $y)
    }
}


