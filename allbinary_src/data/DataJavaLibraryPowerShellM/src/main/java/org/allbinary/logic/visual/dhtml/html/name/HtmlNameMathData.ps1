# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.name

class HtmlNameMathData : JObject {
    [object] $EQUALS = $null
    [object] $PLUS = $null
    [object] $MINUS = $null
    [object] $DIVIDE = $null
    [object] $MULTIPLY = $null
    static [object] $instance = $null

    static HtmlNameMathData() {
        [HtmlNameMathData]::instance = [HtmlNameMathData]::new().jinit_HtmlNameMathData_0()
    }

    [void] initFields_HtmlNameMathData() {
        $this.EQUALS = '_EQUALS_'
        $this.PLUS = '_PLUS_'
        $this.MINUS = '_MINUS_'
        $this.DIVIDE = '_DIVIDE_'
        $this.MULTIPLY = '_MULTIPLY_'
    }
    static [object] getInstance_0() {
        return [HtmlNameMathData]::instance
        return $null
    }
    [object] jinit_HtmlNameMathData_0() {
        $this.jinit_JObject_0()
        $this.initFields_HtmlNameMathData()
        return $this
    }
}


