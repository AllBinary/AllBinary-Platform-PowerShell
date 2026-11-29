# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class TempHorizontalItemIndexDx : ItemIndexDx {
    [object] $scrollCurrentSelectionForm = $null

    [void] initFields_TempHorizontalItemIndexDx() {
    }
    [object] jinit_TempHorizontalItemIndexDx_1($scrollCurrentSelectionForm_l) {
        $this.jinit_ItemIndexDx_0()
        $this.initFields_TempHorizontalItemIndexDx()
        $this.scrollCurrentSelectionForm = $scrollCurrentSelectionForm_l
        return $this
    }
    [object] getDx_4($index, $item, $dx, $dy) {
        return $this.scrollCurrentSelectionForm.getXTempHorizontalForm_4($index, $item, $dx, $dy)
        return $null
    }
}


