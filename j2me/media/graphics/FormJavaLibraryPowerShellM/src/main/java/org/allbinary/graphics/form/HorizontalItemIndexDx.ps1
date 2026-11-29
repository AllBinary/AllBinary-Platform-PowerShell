# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class HorizontalItemIndexDx : ItemIndexDx {
    [object] $scrollCurrentSelectionForm = $null

    [void] initFields_HorizontalItemIndexDx() {
    }
    [object] jinit_HorizontalItemIndexDx_1($scrollCurrentSelectionForm_l) {
        $this.jinit_ItemIndexDx_0()
        $this.initFields_HorizontalItemIndexDx()
        $this.scrollCurrentSelectionForm = $scrollCurrentSelectionForm_l
        return $this
    }
    [object] getDx_4($index, $item, $dx, $dy) {
        return $this.scrollCurrentSelectionForm.getXHorizontalForm_4($index, $item, $dx, $dy)
        return $null
    }
}


