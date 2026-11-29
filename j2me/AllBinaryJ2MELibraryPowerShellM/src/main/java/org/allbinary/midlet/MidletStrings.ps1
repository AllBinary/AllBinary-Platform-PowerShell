# Generated Code Do Not Modify
# package org.allbinary.midlet

class MidletStrings : JObject {
    [object] $COMMAND_ACTION = $null
    static [object] $instance = $null

    static MidletStrings() {
        [MidletStrings]::instance = [MidletStrings]::new().jinit_MidletStrings_0()
    }

    [void] initFields_MidletStrings() {
        $this.COMMAND_ACTION = 'commandAction'
    }

    [object] jinit_MidletStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_MidletStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [MidletStrings]::instance
        return $null
    }
}


