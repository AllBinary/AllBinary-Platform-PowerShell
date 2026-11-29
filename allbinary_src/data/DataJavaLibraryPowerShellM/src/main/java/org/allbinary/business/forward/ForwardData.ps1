# Generated Code Do Not Modify
# package org.allbinary.business.forward

class ForwardData : JObject {
    [object] $PAGE = $null
    [object] $NAME = $null
    [object] $VALUE = $null
    static [object] $instance = $null

    static ForwardData() {
        [ForwardData]::instance = [ForwardData]::new().jinit_ForwardData_0()
    }

    [void] initFields_ForwardData() {
        $this.PAGE = 'FORWARD_PAGE'
        $this.NAME = 'FORWARD_NAME'
        $this.VALUE = 'FORWARD_VALUE'
    }
    [object] jinit_ForwardData_0() {
        $this.jinit_JObject_0()
        $this.initFields_ForwardData()
        return $this
    }
    static [object] getInstance_0() {
        return [ForwardData]::instance
        return $null
    }
}


