# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

class WeaponLayerCircularPool : AllBinaryLayerCircularPool {

    [void] initFields_WeaponLayerCircularPool() {
    }
    [object] jinit_WeaponLayerCircularPool_0() {
        $this.jinit_AllBinaryLayerCircularPool_0()
        $this.initFields_WeaponLayerCircularPool()
        return $this
    }
    [object] getInstanceWeaponLayer_8($sourceLayerInterface, $x, $y, $z, $angle, $otherAngle, $weaponProperties, $scoreable) {
        $weaponLayer = ([AllBinaryLayerCircularPool]$this).getNextInstance_0()
        $weaponLayer.initXYZ_3($x, $y, $z)
        $weaponLayer.init_5($sourceLayerInterface, $angle, $otherAngle, $weaponProperties, $scoreable)
        return $weaponLayer
        return $null
    }
}


