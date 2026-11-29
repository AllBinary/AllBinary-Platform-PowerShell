# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class ScrollSelectionFormHorizontalPaintable : ItemIndexPaintable {
    [object] $scrollSelectionForm = $null

    [void] initFields_ScrollSelectionFormHorizontalPaintable() {
    }
    [object] jinit_ScrollSelectionFormHorizontalPaintable_1($scrollSelectionForm_l) {
        $this.jinit_ItemIndexPaintable_0()
        $this.initFields_ScrollSelectionFormHorizontalPaintable()
        $this.scrollSelectionForm = $scrollSelectionForm_l
        return $this
    }
    [object] paint_5($graphics, $index, $item, $dx, $dy) {
        return $this.scrollSelectionForm.paintItemHorizontal_5($graphics, $index, $item, $dx, $dy)
        return $null
    }
}


