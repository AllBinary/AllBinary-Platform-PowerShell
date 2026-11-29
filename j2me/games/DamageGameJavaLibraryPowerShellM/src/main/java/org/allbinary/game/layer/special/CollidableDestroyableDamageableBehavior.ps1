# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class CollidableDestroyableDamageableBehavior : CollidableBaseBehavior {
    [object] $damageUtil = $null

    [void] initFields_CollidableDestroyableDamageableBehavior() {
        $this.damageUtil = [DamageUtil]::getInstance_0()
    }
    [object] jinit_CollidableDestroyableDamageableBehavior_1($collidable_l) {
        $this.jinit_CollidableBaseBehavior_1($collidable_l)
        $this.initFields_CollidableDestroyableDamageableBehavior()
        return $this
    }
    [object] isCollision_2($ownerLayer, $collisionLayer) {
        if ((-not [JR]::eq($ownerLayer.getGroupInterface_0()[0], $collisionLayer.getGroupInterface_0()[0]))) {
            return ([CollidableBaseBehavior]$this).isCollision_2($ownerLayer, $collisionLayer)
        }
        return $false
        return $null
    }
    [void] collide_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $ownerCollidableDestroyableDamageableLayer = $ownerLayer
        $collidableDestroyableDamageableLayer = $collidableInterfaceCompositeInterface
        $ownerCollidableDestroyableDamageableLayer.damage_2($collidableDestroyableDamageableLayer.getDamage_1(0), 0)
    }
    [object] isCollisionInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        [ForcedLogUtil]::log_2('No Longer Used', $this)
        return $false
        return $null
    }
    [void] collideInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        [ForcedLogUtil]::log_2('No Longer Used', $this)
    }
}


