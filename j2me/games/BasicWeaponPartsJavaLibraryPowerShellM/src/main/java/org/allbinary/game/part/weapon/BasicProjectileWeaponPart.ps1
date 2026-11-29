# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon

class BasicProjectileWeaponPart : BasicWeaponPart {
    [object] $weaponLayerCircularStaticPool = $null

    [void] initFields_BasicProjectileWeaponPart() {
    }
    static [object] createBasicProjectileWeaponPart_2($animationInterface_l, $weaponLayerCircularStaticPool_l) {
        return [BasicProjectileWeaponPart]::new().jinit_BasicProjectileWeaponPart_6($animationInterface_l, [AllBinaryLayer]::NULL_ALLBINARY_LAYER, $weaponLayerCircularStaticPool_l, [WeaponProperties]::NULL_WEAPON_PROPERTIES, [NoScoreable]::getInstance_0(), [RelativeRelationship]::NULL_RELATIVE_RELATIONSHIP)
        return $null
    }
    [object] jinit_BasicProjectileWeaponPart_6($animationInterface_l, $sourceLayerInterface, $weaponLayerCircularStaticPool_l, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l) {
        $this.jinit_BasicWeaponPart_5($animationInterface_l, $sourceLayerInterface, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l)
        $this.initFields_BasicProjectileWeaponPart()
        $this.weaponLayerCircularStaticPool = $weaponLayerCircularStaticPool_l
        return $this
    }
    [void] processScore_5($allbinaryLayerManager, $angle, $otherAngle, $weaponProperties_l, $scoreableInterface_l) {
        $weaponLayer = $this.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8($this.getOwnerLayerInterface_0(), $this.relativeRelationship.getX_0(), $this.relativeRelationship.getY_0(), $this.relativeRelationship.getZ_0(), $angle, $otherAngle, $weaponProperties_l, $scoreableInterface_l)
        $allbinaryLayerManager.append_1($weaponLayer)
    }
}


