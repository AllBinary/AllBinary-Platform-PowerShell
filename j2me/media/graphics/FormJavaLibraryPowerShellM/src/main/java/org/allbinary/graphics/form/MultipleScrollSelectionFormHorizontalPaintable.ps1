# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class MultipleScrollSelectionFormHorizontalPaintable : ItemIndexPaintable {
    [object] $multipleScrollSelectionForm = $null

    [void] initFields_MultipleScrollSelectionFormHorizontalPaintable() {
    }
    [object] jinit_MultipleScrollSelectionFormHorizontalPaintable_1($multipleScrollSelectionForm_l) {
        $this.jinit_ItemIndexPaintable_0()
        $this.initFields_MultipleScrollSelectionFormHorizontalPaintable()
        $this.multipleScrollSelectionForm = $multipleScrollSelectionForm_l
        return $this
    }
    [object] paint_5($graphics, $index, $item, $dx, $dy) {
        return $this.multipleScrollSelectionForm.paintHorizontal_5($graphics, $index, $item, $dx, $dy)
        return $null
    }
}


