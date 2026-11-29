# Generated Code Do Not Modify
# package org.allbinary.game.layer

class CollidableRTSBehavior : CollidableDestroyableDamageableBehavior {

    [void] initFields_CollidableRTSBehavior() {
    }
    [object] jinit_CollidableRTSBehavior_1($collidable_l) {
        $this.jinit_CollidableDestroyableDamageableBehavior_1($collidable_l)
        $this.initFields_CollidableRTSBehavior()
        return $this
    }
    [object] isCollision_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $collisionTypeFactory = [CollisionTypeFactory]::getInstance_0()
        $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer)
        if (([JR]::eq($collisionType, $collisionTypeFactory.PICKUP))) {
        } elseif (([JR]::eq($collisionType, $collisionTypeFactory.COLLISION))) {
            return ([CollidableDestroyableDamageableBehavior]$this).isCollision_2($ownerLayer, $collidableInterfaceCompositeInterface)
        } else {
            if ((((($collidableInterfaceCompositeInterface.getX2_0() -le $ownerLayer.getXP_0()) -or ($collidableInterfaceCompositeInterface.getY2_0() -le $ownerLayer.getYP_0())) -or ($collidableInterfaceCompositeInterface.getYP_0() -ge $ownerLayer.getY2_0())) -or ($collidableInterfaceCompositeInterface.getXP_0() -ge $ownerLayer.getX2_0()))) {
                return $false
            } else {
                return $true
            }
        }
        return $false
        return $null
    }
    [void] collide_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $collisionTypeFactory = [CollisionTypeFactory]::getInstance_0()
        $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer)
        if (([JR]::eq($collisionType, $collisionTypeFactory.PICKUP))) {
        } elseif (([JR]::eq($collisionType, $collisionTypeFactory.COLLISION))) {
            ([CollidableDestroyableDamageableBehavior]$this).collide_2($ownerLayer, $collidableInterfaceCompositeInterface)
        } else {
            $this.collideNone_2($ownerLayer, $collidableInterfaceCompositeInterface)
        }
    }
    [void] collideNone_2($ownerLayer, $collidableInterface) {
    }
}


