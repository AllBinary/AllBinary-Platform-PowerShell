# Generated Code Do Not Modify
# package org.allbinary.game.collision

class CollidableAlwaysPickupNeverCollideBehavior : CollidableNeverCollideBehavior {

    [void] initFields_CollidableAlwaysPickupNeverCollideBehavior() {
    }
    [object] jinit_CollidableAlwaysPickupNeverCollideBehavior_0() {
        $this.jinit_CollidableNeverCollideBehavior_1($true)
        $this.initFields_CollidableAlwaysPickupNeverCollideBehavior()
        return $this
    }
    [object] getCollisionTypeWith_1($layerInterface) {
        return [CollisionTypeFactory]::getInstance_0().PICKUP
        return $null
    }
}


