# Generated Code Do Not Modify
# package org.allbinary.logic.io

class OutputTypeData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static OutputTypeData() {
        [OutputTypeData]::instance = [OutputTypeData]::new().jinit_OutputTypeData_0()
    }

    [void] initFields_OutputTypeData() {
        $this.NAME = 'OUTPUT_TYPE_NAME'
    }
    [object] jinit_OutputTypeData_0() {
        $this.jinit_JObject_0()
        $this.initFields_OutputTypeData()
        return $this
    }
    static [object] getInstance_0() {
        return [OutputTypeData]::instance
        return $null
    }
}


