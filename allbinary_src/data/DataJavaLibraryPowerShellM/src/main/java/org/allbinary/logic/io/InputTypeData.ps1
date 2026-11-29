# Generated Code Do Not Modify
# package org.allbinary.logic.io

class InputTypeData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static InputTypeData() {
        [InputTypeData]::instance = [InputTypeData]::new().jinit_InputTypeData_0()
    }

    [void] initFields_InputTypeData() {
        $this.NAME = 'INPUT_TYPE_NAME'
    }
    static [object] getInstance_0() {
        return [InputTypeData]::instance
        return $null
    }
    [object] jinit_InputTypeData_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputTypeData()
        return $this
    }
}


