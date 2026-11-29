# Generated Code Do Not Modify
# package org.allbinary.canvas

class GameGlobalsFactory : JObject {
    [object] $newCanvas = $false
    [object] $newDisplaybleTime = 0L
    [object] $point = $null
    static [object] $instance = $null

    static GameGlobalsFactory() {
        [GameGlobalsFactory]::instance = [GameGlobalsFactory]::new().jinit_GameGlobalsFactory_0()
    }

    [void] initFields_GameGlobalsFactory() {
        $this.newCanvas = $true
        $this.newDisplaybleTime = [long]([JInteger]::MIN_VALUE)
        $this.point = [PointFactory]::getInstance_0().ZERO_ZERO
    }

    [object] jinit_GameGlobalsFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameGlobalsFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameGlobalsFactory]::instance
        return $null
    }
}


