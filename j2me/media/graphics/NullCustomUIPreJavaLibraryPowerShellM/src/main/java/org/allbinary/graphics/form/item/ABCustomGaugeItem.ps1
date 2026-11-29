# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class ABCustomGaugeItem : ABCustomItem {
    static [object] $NULL_GAUGE_ITEM = $null

    static ABCustomGaugeItem() {
        [ABCustomGaugeItem]::NULL_GAUGE_ITEM = [ABCustomGaugeItem]::new().jinit_ABCustomGaugeItem_5([StringUtil]::getInstance_0().EMPTY_STRING, 1, 0, [BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE)
    }

    [void] initFields_ABCustomGaugeItem() {
    }
    [object] jinit_ABCustomGaugeItem_5($label, $maxValue, $initialValue, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_ABCustomGaugeItem()
        return $this
    }
}


