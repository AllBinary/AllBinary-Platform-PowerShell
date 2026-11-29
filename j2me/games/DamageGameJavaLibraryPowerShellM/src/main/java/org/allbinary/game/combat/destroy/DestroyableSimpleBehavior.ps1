# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy

class DestroyableSimpleBehavior : DestroyableBaseBehavior {
    [object] $ownerLayer = $null
    [object] $destroyed = $false

    [void] initFields_DestroyableSimpleBehavior() {
        $this.destroyed = $false
    }
    [object] jinit_DestroyableSimpleBehavior_1($ownerLayer_l) {
        $this.jinit_DestroyableBaseBehavior_0()
        $this.initFields_DestroyableSimpleBehavior()
        $this.ownerLayer = $ownerLayer_l
        return $this
    }
    [object] isDestroyed_0() {
        return $this.destroyed
        return $null
    }
    [void] setDestroyed_1($destroyed_l) {
        $this.destroyed = $destroyed_l
        if ($this.isDestroyed_0()) {
            [DestroyedLayerProcessor]::getInstance_0().add_1($this.ownerLayer)
        }
    }
}


