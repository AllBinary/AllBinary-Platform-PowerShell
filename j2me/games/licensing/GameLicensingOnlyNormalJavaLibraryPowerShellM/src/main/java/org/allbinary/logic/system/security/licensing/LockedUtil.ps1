# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LockedUtil : JObject {
    static [string] $jinterfaces = ' LockedUtilInterface '
    static [object] $instance = $null

    static LockedUtil() {
        [LockedUtil]::instance = [LockedUtil]::new().jinit_LockedUtil_0()
    }

    [void] initFields_LockedUtil() {
    }

    [object] jinit_LockedUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_LockedUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [LockedUtil]::instance
        return $null
    }
    [object] isLocked_0() {
        return $false
        return $null
    }
    [object] isLockedFeature_1($lockableFeatrue) {
        return $false
        return $null
    }
}


