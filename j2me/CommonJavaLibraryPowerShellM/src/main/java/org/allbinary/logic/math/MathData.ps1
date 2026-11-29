# Generated Code Do Not Modify
# package org.allbinary.logic.math

class MathData : JObject {
    [object] $EQUALS = $null
    [object] $PLUS = $null
    [object] $GREATER_THAN = $null
    [object] $MINUS = $null
    [object] $DIVIDE = $null
    [object] $MULTIPLY = $null
    static [object] $instance = $null

    static MathData() {
        [MathData]::instance = [MathData]::new().jinit_MathData_0()
    }

    [void] initFields_MathData() {
        $this.PLUS = '+'
        $this.GREATER_THAN = '>'
    }
    static [object] getInstance_0() {
        return [MathData]::instance
        return $null
    }
    [object] jinit_MathData_0() {
        $this.jinit_JObject_0()
        $this.initFields_MathData()
        $commonSeps = [CommonSeps]::getInstance_0()
        $this.EQUALS = $commonSeps.EQUALS
        $this.MINUS = $commonSeps.DASH
        $this.DIVIDE = $commonSeps.FORWARD_SLASH
        $this.MULTIPLY = [CommonPhoneStrings]::getInstance_0().STAR
        return $this
    }
}


