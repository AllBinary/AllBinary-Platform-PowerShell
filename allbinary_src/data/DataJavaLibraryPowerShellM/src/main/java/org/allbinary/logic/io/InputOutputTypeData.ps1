# Generated Code Do Not Modify
# package org.allbinary.logic.io

class InputOutputTypeData : JObject {
    [object] $NAME = $null
    [object] $FILE = $null
    [object] $RESPONSE = $null
    [object] $DB = $null
    [object] $JSP = $null
    [object] $JSP_FRAGMENT = $null
    [object] $PHP = $null
    [object] $ASP = $null
    [object] $PL = $null
    [object] $DEFAULT = $null
    [object] $DEFAULT_FRAGMENT = $null
    static [object] $instance = $null

    static InputOutputTypeData() {
        [InputOutputTypeData]::instance = [InputOutputTypeData]::new().jinit_InputOutputTypeData_0()
    }

    [void] initFields_InputOutputTypeData() {
        $this.NAME = 'INPUT_OUTPUT_TYPE_NAME'
        $this.FILE = 'INPUT_OUTPUT_TYPE_FILE'
        $this.RESPONSE = 'INPUT_OUTPUT_TYPE_RESPONSE'
        $this.DB = 'INPUT_OUTPUT_TYPE_DB'
        $this.JSP = 'jsp'
        $this.JSP_FRAGMENT = 'jspf'
        $this.PHP = 'php'
        $this.ASP = 'asp'
        $this.PL = 'pl'
        $this.DEFAULT = $this.JSP
        $this.DEFAULT_FRAGMENT = $this.JSP_FRAGMENT
    }
    static [object] getInstance_0() {
        return [InputOutputTypeData]::instance
        return $null
    }
    [object] jinit_InputOutputTypeData_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputOutputTypeData()
        return $this
    }
}


