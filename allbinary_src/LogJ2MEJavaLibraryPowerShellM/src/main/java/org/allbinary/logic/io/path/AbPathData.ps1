# Generated Code Do Not Modify
# package org.allbinary.logic.io.path

class AbPathData : JObject {
    [object] $EXTENSION_SEP = $null
    [object] $SEPARATORCHAR = 0
    [object] $SEPARATOR = $null
    static [object] $instance = $null

    static AbPathData() {
        [AbPathData]::instance = [AbPathData]::new().jinit_AbPathData_0()
    }

    [void] initFields_AbPathData() {
        $this.EXTENSION_SEP = [CommonSeps]::getInstance_0().PERIOD
        $this.SEPARATORCHAR = 47
        $this.SEPARATOR = [CommonSeps]::getInstance_0().FORWARD_SLASH
    }
    static [object] getInstance_0() {
        return [AbPathData]::instance
        return $null
    }
    [object] jinit_AbPathData_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbPathData()
        return $this
    }
}


