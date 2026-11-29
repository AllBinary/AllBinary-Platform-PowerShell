# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input

class HtmlValueInput : HtmlInput {
    [object] $value_0 = $null
    [object] $VALUE_5 = $null

    [void] initFields_HtmlValueInput() {
        $this.VALUE_5 = 'VALUE'
    }
    [object] jinit_HtmlValueInput_5($before_l, $type_l, $name_l, $value_l, $after_l) {
        $this.jinit_HtmlInput_4($before_l, $type_l, $name_l, $after_l)
        $this.initFields_HtmlValueInput()
        $stringUtil = [StringUtil]::getInstance_0()
        $this.value_0 = $stringUtil.EMPTY_STRING
        $this.addAttribute_2($this.VALUE_5, $value_l)
        return $this
    }
}


