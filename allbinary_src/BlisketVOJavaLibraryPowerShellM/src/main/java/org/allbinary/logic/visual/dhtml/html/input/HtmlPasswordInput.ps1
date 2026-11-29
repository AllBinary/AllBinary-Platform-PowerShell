# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input

class HtmlPasswordInput : HtmlLengthInput {

    [void] initFields_HtmlPasswordInput() {
    }
    [object] jinit_HtmlPasswordInput_4($before_l, $name_l, $value_l, $after_l) {
        $this.jinit_HtmlLengthInput_5($before_l, [HtmlInputData]::getInstance_0().PASSWORD, $name_l, $value_l, $after_l)
        $this.initFields_HtmlPasswordInput()
        $this.setSize_1(32)
        $this.setMaxLength_1(128)
        return $this
    }
}


