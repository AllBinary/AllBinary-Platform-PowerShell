# Generated Code Do Not Modify
# package org.allbinary.game

class BasicGameInfoFactory : JObject {
    [object] $currentReleaseIndex = 0
    [object] $currentDestroyIndex = 0
    [object] $total = 0
    static [object] $SINGLETON = $null

    static BasicGameInfoFactory() {
        [BasicGameInfoFactory]::SINGLETON = [BasicGameInfoFactory]::new().jinit_BasicGameInfoFactory_0()
    }

    [void] initFields_BasicGameInfoFactory() {
    }
    static [object] getInstance_0() {
        return [BasicGameInfoFactory]::SINGLETON
        return $null
    }
    [object] jinit_BasicGameInfoFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicGameInfoFactory()
        return $this
    }
    [void] init_1($total_l) {
        $this.currentReleaseIndex = 0
        $this.currentDestroyIndex = 0
        $this.total = $total_l
    }
    [object] isPeaked_0() {
        if (($this.currentDestroyIndex -ge $this.total)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] howManyLeft_0() {
        return [JR]::i32($this.total - $this.currentDestroyIndex)
        return $null
    }
}


