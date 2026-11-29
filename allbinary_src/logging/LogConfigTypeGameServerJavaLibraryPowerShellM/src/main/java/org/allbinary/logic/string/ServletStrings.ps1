# Generated Code Do Not Modify
# package org.allbinary.logic.string

class ServletStrings : JObject {
    [object] $DOPOST = $null
    [object] $DOGET = $null
    [object] $REQUEST_EXCEPTION = $null
    static [object] $instance = $null

    static ServletStrings() {
        [ServletStrings]::instance = [ServletStrings]::new().jinit_ServletStrings_0()
    }

    [void] initFields_ServletStrings() {
        $this.DOPOST = 'doPost'
        $this.DOGET = 'doGet'
        $this.REQUEST_EXCEPTION = 'Request Failed'
    }

    [object] jinit_ServletStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_ServletStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [ServletStrings]::instance
        return $null
    }
}


