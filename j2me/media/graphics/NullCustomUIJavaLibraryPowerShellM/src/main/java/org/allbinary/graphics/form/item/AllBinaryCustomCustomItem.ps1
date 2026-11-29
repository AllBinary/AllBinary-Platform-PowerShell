# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class AllBinaryCustomCustomItem : ABCustomItem {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null

    [void] initFields_AllBinaryCustomCustomItem() {
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [object] jinit_AllBinaryCustomCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_AllBinaryCustomCustomItem()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
    }
}


