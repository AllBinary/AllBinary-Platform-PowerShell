# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class LockedResources : JObject {
    [object] $LOCKED_DEMO_GAME_FEATURE_RESOURCE = $null
    static [object] $instance = $null

    static LockedResources() {
        [LockedResources]::instance = [LockedResources]::new().jinit_LockedResources_0()
    }

    [void] initFields_LockedResources() {
        $this.LOCKED_DEMO_GAME_FEATURE_RESOURCE = '/locked_demo_game_feature_64_by_64.png'
    }

    [object] jinit_LockedResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_LockedResources()
        return $this
    }
    static [object] getInstance_0() {
        return [LockedResources]::instance
        return $null
    }
}


