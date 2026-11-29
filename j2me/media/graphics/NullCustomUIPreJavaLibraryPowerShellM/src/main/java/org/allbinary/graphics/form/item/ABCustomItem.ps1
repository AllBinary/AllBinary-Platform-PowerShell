# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class ABCustomItem : JObject {
    static [object] $NULL_CUSTOM_ITEM = $null

    static ABCustomItem() {
        [ABCustomItem]::NULL_CUSTOM_ITEM = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_ABCustomItem() {
    }
    static [object] getNullInstance_0() {
        if (([JR]::eq([ABCustomItem]::NULL_CUSTOM_ITEM, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [ABCustomItem]::NULL_CUSTOM_ITEM = [ABCustomItem]::new().jinit_ABCustomItem_3([StringUtil]::getInstance_0().EMPTY_STRING, [BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE)
        }
        return [ABCustomItem]::NULL_CUSTOM_ITEM
        return $null
    }
    [object] jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_JObject_0()
        $this.initFields_ABCustomItem()
        return $this
    }
    [void] setOwner_1($owner) {
    }
    [void] paintXY_3($graphics, $x, $y) {
    }
    [void] paintUnselected_3($graphics, $x, $y) {
    }
    [object] isFocusable_0() {
        return $false
        return $null
    }
    [object] getLabel_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [void] setLabel_1($label) {
    }
    [object] getHeight_0() {
        return 0
        return $null
    }
    [void] setHeight_1($height) {
    }
    [object] getValue_0() {
        return [JR]::f32(0.0)
        return $null
    }
    [void] setValue_1($value) {
    }
    [object] getMinimumWidth_0() {
        return 0
        return $null
    }
    [object] getMinimumHeight_0() {
        return 0
        return $null
    }
    [void] preMeasurement_1($graphics) {
    }
}


