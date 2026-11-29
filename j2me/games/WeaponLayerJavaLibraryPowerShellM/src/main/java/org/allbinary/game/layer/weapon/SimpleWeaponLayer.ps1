# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

class SimpleWeaponLayer : WeaponLayer {

    [void] initFields_SimpleWeaponLayer() {
    }
    static [object] createDestroyed_0() {
        return [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().getProcedural_1([ExplosionResources]::getInstance_0().THIRD_EXPLOSION_RESOURCE).getInstanceAnimation_1([NullIndexedAnimationFactory]::getFactoryInstance_0().getInstance_1(0))
        return $null
    }
    [object] jinit_SimpleWeaponLayer_8($name, $remoteInfo_l, $multiPlayerType_l, $movement_l, $animationInterface_l, $destroyedAnimationInterface_l, $rectangle, $viewPosition) {
        $this.jinit_WeaponLayer_8($name, $remoteInfo_l, $multiPlayerType_l, $movement_l, $animationInterface_l, $destroyedAnimationInterface_l, $rectangle, $viewPosition)
        $this.initFields_SimpleWeaponLayer()
        $this.setCollidableInferface_1([CollidableWeaponBehavior]::new().jinit_CollidableWeaponBehavior_1($true))
        return $this
    }
}


