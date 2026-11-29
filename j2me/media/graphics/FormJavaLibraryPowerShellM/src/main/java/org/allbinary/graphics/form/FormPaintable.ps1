# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class FormPaintable : Paintable {
    [object] $form = $null

    [void] initFields_FormPaintable() {
    }
    [object] jinit_FormPaintable_1($form_l) {
        $this.jinit_Paintable_0()
        $this.initFields_FormPaintable()
        $this.form = $form_l
        return $this
    }
    [void] paint_1($graphics) {
        $this.form.paint_1($graphics)
    }
    [object] getForm_0() {
        return $this.form
        return $null
    }
}


