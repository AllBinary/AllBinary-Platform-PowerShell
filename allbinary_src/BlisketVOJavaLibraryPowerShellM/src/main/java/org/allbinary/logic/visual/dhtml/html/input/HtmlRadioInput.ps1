# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input

class HtmlRadioInput : HtmlValueInput {
    [object] $CHECKED = $null

    [void] initFields_HtmlRadioInput() {
        $this.CHECKED = 'checked'
    }
    [object] jinit_HtmlRadioInput_4($before_l, $name_l, $value_l, $after_l) {
        $this.jinit_HtmlValueInput_5($before_l, [HtmlInputData]::getInstance_0().RADIO, $name_l, $value_l, $after_l)
        $this.initFields_HtmlRadioInput()
        return $this
    }
    [void] setSelected_0() {
        ([HtmlValueInput]$this).addAttribute_2($this.CHECKED, [BooleanFactory]::getInstance_0().TRUE_STRING)
    }
}


