# Generated Code Do Not Modify
# package org.allbinary.game.tick

class NullTickable : JObject {
    static [string] $jinterfaces = ' TickableInterface '
    [object] $NAME = $null
    static [object] $SINGLETON = $null

    static NullTickable() {
        [NullTickable]::SINGLETON = [NullTickable]::new().jinit_NullTickable_0()
    }

    [void] initFields_NullTickable() {
        $this.NAME = 'NulLTickable'
    }

    [object] jinit_NullTickable_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullTickable()
        return $this
    }
    static [object] getInstance_0() {
        return [NullTickable]::SINGLETON
        return $null
    }
    [void] processTick_1($allBinaryLayerManager) {
    }
    [object] getName_0() {
        return $this.NAME
        return $null
    }
}


