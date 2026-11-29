# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class MultipleScrollSelectionFormVerticalPaintable : ItemIndexPaintable {
    [object] $multipleScrollSelectionForm = $null

    [void] initFields_MultipleScrollSelectionFormVerticalPaintable() {
    }
    [object] jinit_MultipleScrollSelectionFormVerticalPaintable_1($multipleScrollSelectionForm_l) {
        $this.jinit_ItemIndexPaintable_0()
        $this.initFields_MultipleScrollSelectionFormVerticalPaintable()
        $this.multipleScrollSelectionForm = $multipleScrollSelectionForm_l
        return $this
    }
    [object] paint_5($graphics, $index, $item, $dx, $dy) {
        return $this.multipleScrollSelectionForm.paintVertical_5($graphics, $index, $item, $dx, $dy)
        return $null
    }
}


