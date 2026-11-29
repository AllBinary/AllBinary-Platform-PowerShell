# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

class CollidableDamageWeaponBehavior : CollidableDestroyableDamageableBehavior {
    [object] $collided = $false
    [object] $collisionHelper = $null

    [void] initFields_CollidableDamageWeaponBehavior() {
    }
    [object] jinit_CollidableDamageWeaponBehavior_1($collidable_l) {
        $this.jinit_CollidableDestroyableDamageableBehavior_1($collidable_l)
        $this.initFields_CollidableDamageWeaponBehavior()
        $this.setCollided_1($false)
        $this.setCollidable_1($true)
        $this.collisionHelper = [CollidableHelperFactory]::getInstance_0()
        return $this
    }
    [void] init_1($sourceLayerInterface) {
        $this.setCollided_1($false)
        $this.collisionHelper.setOwnerLayerInterface_1($sourceLayerInterface)
    }
    [object] isCollision_2($ownerLayer, $collisionLayer) {
        if ($this.collisionHelper.isCollidable_1($collisionLayer)) {
            if ((-not [JR]::eq($ownerLayer.getGroupInterface_0()[0], $collisionLayer.getGroupInterface_0()[0]))) {
                return ([CollidableDestroyableDamageableBehavior]$this).isCollision_2($ownerLayer, $collisionLayer)
            }
        }
        return $false
        return $null
    }
    [void] collide_2($ownerLayer, $collisionLayer) {
        ([CollidableDestroyableDamageableBehavior]$this).collide_2($ownerLayer, $collisionLayer)
        $this.collided = $true
    }
    [object] isCollisionInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        if ($this.collisionHelper.isCollidable_1($collidableInterfaceCompositeInterface)) {
            $layerInterface = $collidableInterfaceCompositeInterface
            if ((-not [JR]::eq($ownerLayer.getGroupInterface_0()[0], $layerInterface.getGroupInterface_0()[0]))) {
                if ($this.layerCollisionUtil.isCollision_2($ownerLayer, $layerInterface)) {
                    return $true
                }
            }
        }
        return $false
        return $null
    }
    [void] collideInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $this.damageUtil.process_2($ownerLayer, $collidableInterfaceCompositeInterface)
        $this.collided = $true
    }
    [object] getCollisionTypeWith_1($layerInterface) {
        return [CollisionTypeFactory]::getInstance_0().COLLISION
        return $null
    }
    [object] isCollided_0() {
        return $this.collided
        return $null
    }
    [void] setCollided_1($collided_l) {
        $this.collided = $collided_l
    }
}


