# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

class DamageWeaponLayer : WeaponLayer {

    [void] initFields_DamageWeaponLayer() {
    }
    [object] jinit_DamageWeaponLayer_11($name, $remoteInfo_l, $movement_l, $animationInterface_l, $destroyedAnimationInterface_l, $rectangle, $viewPosition, $username, $actorSessionId, $id, $multiPlayerType_l) {
        $this.jinit_WeaponLayer_8($name, $remoteInfo_l, $multiPlayerType_l, $movement_l, $animationInterface_l, $destroyedAnimationInterface_l, $rectangle, $viewPosition)
        $this.initFields_DamageWeaponLayer()
        $this.setCollidableInferface_1([CollidableDamageWeaponBehavior]::new().jinit_CollidableDamageWeaponBehavior_1($true))
        return $this
    }
}


