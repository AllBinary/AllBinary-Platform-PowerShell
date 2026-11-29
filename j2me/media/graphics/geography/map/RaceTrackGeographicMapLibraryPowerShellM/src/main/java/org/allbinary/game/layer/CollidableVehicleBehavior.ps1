# Generated Code Do Not Modify
# package org.allbinary.game.layer

class CollidableVehicleBehavior : CollidableDestroyableDamageableBehavior {
    [object] $totalImpactVelocity = 0L
    [object] $halfImpactVelocityX = 0L
    [object] $halfImpactVelocityY = 0L

    [void] initFields_CollidableVehicleBehavior() {
        $this.totalImpactVelocity = 0L
    }
    [object] jinit_CollidableVehicleBehavior_1($collidable_l) {
        $this.jinit_CollidableDestroyableDamageableBehavior_1($collidable_l)
        $this.initFields_CollidableVehicleBehavior()
        return $this
    }
    [void] collide_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $collisionTypeFactory = [CollisionTypeFactory]::getInstance_0()
        $collisionType = $collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1($ownerLayer)
        if (([JR]::eq($collisionType, $collisionTypeFactory.PICKUP))) {
            $collidableDestroyableDamageableLayer = ($ownerLayer)
            $collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1($collidableInterfaceCompositeInterface)
        } elseif (([JR]::eq($collisionType, $collisionTypeFactory.COLLISION))) {
            ([CollidableDestroyableDamageableBehavior]$this).collide_2($ownerLayer, $collidableInterfaceCompositeInterface)
        } else {
            $this.collideVehicle_2($ownerLayer, $collidableInterfaceCompositeInterface)
        }
    }
    [void] collideInterface_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        [ForcedLogUtil]::log_2('Don''t Use Interface Version It Is Slower', $this)
    }
    [void] collideVehicle_2($ownerLayer, $vehiclePropertiesCompositeInterface) {
        $ownerVehicleLayerInterface = ($ownerLayer)
        $ownerVehicleProperties = $ownerVehicleLayerInterface.getVehicleProperties_0()
        $vehicleProperties = $vehiclePropertiesCompositeInterface.getVehicleProperties_0()
        $impactVelocityX = ($ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0() - $vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0())
        $impactVelocityY = ($ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0() - $vehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0())
        if (($impactVelocityX -ne 0L)) {
            $this.halfImpactVelocityX = (([long]$impactVelocityX -shr 1))
            $ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1($this.halfImpactVelocityX)
            $vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1($this.halfImpactVelocityX)
        } else {
        }
        if (($impactVelocityY -ne 0L)) {
            $this.halfImpactVelocityY = (([long]$impactVelocityY -shr 1))
            $ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().addlong_1($this.halfImpactVelocityY)
            $vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1($this.halfImpactVelocityY)
        } else {
        }
        $this.collideFriction_1($ownerVehicleLayerInterface)
        $this.collideFriction_1($vehiclePropertiesCompositeInterface)
        $this.totalImpactVelocity = [JR]::i64($impactVelocityX + $impactVelocityY)
    }
    [void] collideFriction_1($vehiclePropertiesCompositeInterface) {
        $vehicleFrictionProperties = $vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0()
        $vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2($vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVelocityProperties_0(), $vehicleFrictionProperties.getCrashFrictionNominator_0())
    }
}


