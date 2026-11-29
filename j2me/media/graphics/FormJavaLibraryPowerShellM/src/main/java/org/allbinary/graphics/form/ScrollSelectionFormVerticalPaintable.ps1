# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class ScrollSelectionFormVerticalPaintable : ItemIndexPaintable {
    [object] $scrollSelectionForm = $null

    [void] initFields_ScrollSelectionFormVerticalPaintable() {
    }
    [object] jinit_ScrollSelectionFormVerticalPaintable_1($scrollSelectionForm_l) {
        $this.jinit_ItemIndexPaintable_0()
        $this.initFields_ScrollSelectionFormVerticalPaintable()
        $this.scrollSelectionForm = $scrollSelectionForm_l
        return $this
    }
    [object] paint_5($graphics, $index, $item, $dx, $dy) {
        return $this.scrollSelectionForm.paintItemVertical_5($graphics, $index, $item, $dx, $dy)
        return $null
    }
}


