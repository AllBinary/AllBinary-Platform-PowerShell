# Generated Code Do Not Modify
# package org.allbinary.logic.system.os

class NoOperatingSystem : GenericOperatingSystem {
    static [object] $NO_OPERATING_SYSTEM = $null

    static NoOperatingSystem() {
        [NoOperatingSystem]::NO_OPERATING_SYSTEM = [GenericOperatingSystem]::new().jinit_GenericOperatingSystem_0()
    }

    [void] initFields_NoOperatingSystem() {
    }
    [object] jinit_NoOperatingSystem_0() {
        $this.jinit_GenericOperatingSystem_0()
        $this.initFields_NoOperatingSystem()
        return $this
    }
}


