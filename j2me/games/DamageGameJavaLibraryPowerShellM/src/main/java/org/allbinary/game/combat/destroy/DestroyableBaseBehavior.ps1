# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy

class DestroyableBaseBehavior : JObject {
    static [string] $jinterfaces = ' DestroyableInterface '
    static [object] $instance = $null

    static DestroyableBaseBehavior() {
        [DestroyableBaseBehavior]::instance = [DestroyableBaseBehavior]::new().jinit_DestroyableBaseBehavior_0()
    }

    [void] initFields_DestroyableBaseBehavior() {
    }

    [object] jinit_DestroyableBaseBehavior_0() {
        $this.jinit_JObject_0()
        $this.initFields_DestroyableBaseBehavior()
        return $this
    }
    static [object] getInstance_0() {
        return [DestroyableBaseBehavior]::instance
        return $null
    }
    [object] getName_0() {
        return [JR]::getClass($this).getName_0()
        return $null
    }
    [object] isDestroyed_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
        return $null
    }
    [void] setDestroyed_1($destroyed) {
    }
}


