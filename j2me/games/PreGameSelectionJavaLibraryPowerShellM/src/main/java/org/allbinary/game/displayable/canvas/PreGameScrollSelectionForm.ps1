# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class PreGameScrollSelectionForm : ScrollCurrentSelectionForm {

    [void] initFields_PreGameScrollSelectionForm() {
    }
    [object] jinit_PreGameScrollSelectionForm_5($title, $items, $formPaintableFactory, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ScrollCurrentSelectionForm_8($title, $items, $formPaintableFactory, 0, 3, $false, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_PreGameScrollSelectionForm()
        return $this
    }
    [void] init_1($rectangle_l) {
        ([ScrollCurrentSelectionForm]$this).init_2($rectangle_l, [FormTypeFactory]::getInstance_0().TEMP_HORIZONTAL_FORM)
    }
}


