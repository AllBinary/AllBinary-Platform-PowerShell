# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable

class GameTickDisplayInfoSingleton : JObject {
    [object] $displayInfoSingleton = $null
    [object] $lastWidth = 0
    [object] $lastHeight = 0
    [object] $lastHalfWidth = 0
    [object] $lastHalfHeight = 0
    static [object] $instance = $null

    static GameTickDisplayInfoSingleton() {
        [GameTickDisplayInfoSingleton]::instance = [GameTickDisplayInfoSingleton]::new().jinit_GameTickDisplayInfoSingleton_0()
    }

    [void] initFields_GameTickDisplayInfoSingleton() {
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.lastWidth = $this.displayInfoSingleton.getLastWidth_0()
        $this.lastHeight = $this.displayInfoSingleton.getLastHeight_0()
        $this.lastHalfWidth = $this.displayInfoSingleton.getLastHalfWidth_0()
        $this.lastHalfHeight = $this.displayInfoSingleton.getLastHalfHeight_0()
    }

    [object] jinit_GameTickDisplayInfoSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameTickDisplayInfoSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [GameTickDisplayInfoSingleton]::instance
        return $null
    }
    [void] update_0() {
        $this.lastWidth = $this.displayInfoSingleton.getLastWidth_0()
        $this.lastHeight = $this.displayInfoSingleton.getLastHeight_0()
        $this.lastHalfWidth = $this.displayInfoSingleton.getLastHalfWidth_0()
        $this.lastHalfHeight = $this.displayInfoSingleton.getLastHalfHeight_0()
    }
    [object] getLastWidth_0() {
        return $this.lastWidth
        return $null
    }
    [object] getLastHeight_0() {
        return $this.lastHeight
        return $null
    }
    [object] getLastHalfWidth_0() {
        return $this.lastHalfWidth
        return $null
    }
    [object] getLastHalfHeight_0() {
        return $this.lastHalfHeight
        return $null
    }
}


