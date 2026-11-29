# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class CollidableCharacterNoDamageBehavior : CollidableDestroyableDamageableBehavior {

    [void] initFields_CollidableCharacterNoDamageBehavior() {
    }
    [object] jinit_CollidableCharacterNoDamageBehavior_1($collidable_l) {
        $this.jinit_CollidableDestroyableDamageableBehavior_1($collidable_l)
        $this.initFields_CollidableCharacterNoDamageBehavior()
        return $this
    }
    [void] collide_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $collisionTypeFactory = [CollisionTypeFactory]::getInstance_0()
        $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer)
        if (([JR]::eq($collisionType, $collisionTypeFactory.PICKUP))) {
            $collidableDestroyableDamageableLayer = $ownerLayer
            $collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1($collidableInterfaceCompositeInterface)
        } else {
        }
    }
    [void] collideInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, $this)
    }
}


