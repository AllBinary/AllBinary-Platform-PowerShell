# Generated Code Do Not Modify
# package org.allbinary.init

class Init : JObject {
    static [string] $jinterfaces = ' InitInterface '
    [object] $commonStrings = $null

    [void] initFields_Init() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_Init_0() {
        $this.jinit_JObject_0()
        $this.initFields_Init()
        return $this
    }
    [void] init_0() {
    }
}


