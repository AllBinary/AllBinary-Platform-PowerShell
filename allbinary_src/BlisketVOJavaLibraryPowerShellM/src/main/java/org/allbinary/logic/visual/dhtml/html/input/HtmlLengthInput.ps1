# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input

class HtmlLengthInput : HtmlValueInput {
    [object] $MAXLENGTH = $null
    [object] $SIZE_4 = $null
    [object] $length = $null
    [object] $size_0 = $null

    [void] initFields_HtmlLengthInput() {
        $this.MAXLENGTH = 'MAXLENGTH'
        $this.SIZE_4 = 'SIZE'
    }
    [object] jinit_HtmlLengthInput_5($before_l, $type_l, $name_l, $value_l, $after_l) {
        $this.jinit_HtmlValueInput_5($before_l, $type_l, $name_l, $value_l, $after_l)
        $this.initFields_HtmlLengthInput()
        return $this
    }
    [void] setMaxLength_1($length_l) {
        $this.Length = [JString]::newString_1($length_l.toString_0())
        $this.addAttribute_2($this.MAXLENGTH, $this.Length)
    }
    [void] setSize_1($size_l) {
        $this.size_0 = [JString]::newString_1($size_l.toString_0())
        $this.addAttribute_2($this.MAXLENGTH, $this.size_0)
    }
}


