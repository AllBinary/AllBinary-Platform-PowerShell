# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class ABCustomForm : AllBinaryCustomScreen {
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_ABCustomForm() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ABCustomForm_4($title, $items, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_AllBinaryCustomScreen_0()
        $this.initFields_ABCustomForm()
        return $this
    }
    [object] getAllitems_0() {
        return [object[]]::new(0)
        return $null
    }
    [object] size_0() {
        return 0
        return $null
    }
    [void] setSelectedIndex_1($index) {
    }
    [object] getSelectedIndex_0() {
        return 0
        return $null
    }
    [void] deleteAll_0() {
    }
    [void] delete_1($itemNum) {
    }
    [object] append_1($item) {
        return [JR]::i32(-1)
        return $null
    }
    [void] insert_2($itemNum, $item) {
    }
    [void] set_2($itemNum, $item) {
    }
    [object] get_1($itemNum) {
        return [ABCustomItem]::getNullInstance_0()
        return $null
    }
    [object] getWidth_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] paint_1($graphics) {
    }
    [object] getTitle_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
}


