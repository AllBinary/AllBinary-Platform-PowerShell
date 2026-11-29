# Generated Code Do Not Modify
# package org.allbinary.game

class NullIntermissionEnableListener : JObject {
    static [string] $jinterfaces = ' IntermissionEnableListenerInterface '
    static [object] $SINGLETON = $null

    static NullIntermissionEnableListener() {
        [NullIntermissionEnableListener]::SINGLETON = [NullIntermissionEnableListener]::new().jinit_NullIntermissionEnableListener_0()
    }

    [void] initFields_NullIntermissionEnableListener() {
    }
    static [object] getInstance_0() {
        return [NullIntermissionEnableListener]::SINGLETON
        return $null
    }
    [object] jinit_NullIntermissionEnableListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullIntermissionEnableListener()
        return $this
    }
    [void] notifyIntermission_1($enable) {
    }
}


