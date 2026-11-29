# Generated Code Do Not Modify
# package org.allbinary.game.collision

class CollidableNeverCollideBehavior : CollidableBaseBehavior {

    [void] initFields_CollidableNeverCollideBehavior() {
    }
    [object] jinit_CollidableNeverCollideBehavior_1($isCollidable) {
        $this.jinit_CollidableBaseBehavior_1($isCollidable)
        $this.initFields_CollidableNeverCollideBehavior()
        return $this
    }
    [object] isCollision_2($ownerLayer, $allbinaryCollidableLayer) {
        return $false
        return $null
    }
    [void] collide_2($ownerLayer, $allbinaryCollidableLayer) {
    }
    [void] collideInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
    }
    [object] isCollisionInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        return $false
        return $null
    }
}


