# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class VerticalItemIndexDx : ItemIndexDx {
    [object] $scrollCurrentSelectionForm = $null

    [void] initFields_VerticalItemIndexDx() {
    }
    [object] jinit_VerticalItemIndexDx_1($scrollCurrentSelectionForm_l) {
        $this.jinit_ItemIndexDx_0()
        $this.initFields_VerticalItemIndexDx()
        $this.scrollCurrentSelectionForm = $scrollCurrentSelectionForm_l
        return $this
    }
    [object] getDx_4($index, $item, $dx, $dy) {
        return $this.scrollCurrentSelectionForm.getXVerticalForm_4($index, $item, $dx, $dy)
        return $null
    }
}


