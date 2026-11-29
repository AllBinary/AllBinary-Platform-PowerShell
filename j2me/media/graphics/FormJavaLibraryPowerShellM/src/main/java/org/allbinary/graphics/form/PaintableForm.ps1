# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class PaintableForm : ABCustomForm {
    [object] $canvasStrings = $null
    [object] $rectangle = $null
    [object] $x = 0
    [object] $y = 0
    [object] $formType = $null
    static [object] $NULL_PAINTABLE_FORM = $null

    static PaintableForm() {
        [PaintableForm]::NULL_PAINTABLE_FORM = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_PaintableForm() {
        $this.canvasStrings = [CanvasStrings]::getInstance_0()
        $this.rectangle = [RectangleFactory]::SINGLETON
        $this.formType = [FormTypeFactory]::getInstance_0().NULL_FORM_TYPE
    }
    static [object] getNullPaintableForm_0() {
        if (([JR]::eq([PaintableForm]::NULL_PAINTABLE_FORM, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [PaintableForm]::NULL_PAINTABLE_FORM = [PaintableForm]::new().jinit_PaintableForm_4([StringUtil]::getInstance_0().EMPTY_STRING, [object[]]::new(0), [BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE)
        }
        return [PaintableForm]::NULL_PAINTABLE_FORM
        return $null
    }
    [object] jinit_PaintableForm_4($title, $items, $backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_ABCustomForm_4($title, $items, $backgroundBasicColor, $foregroundBasicColor)
        $this.initFields_PaintableForm()
        $this.setSelectedIndex_1(0)
        return $this
    }
    [void] init_2($rectangle_l, $formType_l) {
        $this.rectangle = $rectangle_l
        $point = $this.rectangle.getPoint_0()
        $this.x = $point.getX_0()
        $this.y = $point.getY_0()
        $this.formType = $formType_l
    }
    [object] getWidth_0() {
        return $this.rectangle.getWidth_0()
        return $null
    }
}


