# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LockableFeatureFactory : JObject {
    [object] $list = $null
    static [object] $instance = $null

    static LockableFeatureFactory() {
        [LockableFeatureFactory]::instance = [LockableFeatureFactory]::new().jinit_LockableFeatureFactory_0()
    }

    [void] initFields_LockableFeatureFactory() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_LockableFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LockableFeatureFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [LockableFeatureFactory]::instance
        return $null
    }
    [object] getList_0() {
        return $this.list
        return $null
    }
}


