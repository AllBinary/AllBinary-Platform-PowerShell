# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon

class BasicWeaponPartCircularPool : JObject {
    [object] $basicWeaponPart = $null
    static [object] $NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = $null

    static BasicWeaponPartCircularPool() {
        [BasicWeaponPartCircularPool]::NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = [BasicWeaponPartCircularPool]::new().jinit_BasicWeaponPartCircularPool_0()
    }

    [void] initFields_BasicWeaponPartCircularPool() {
        $this.basicWeaponPart = [BasicWeaponPart]::NULL_BASIC_WEAPON_PART
    }

    [object] jinit_BasicWeaponPartCircularPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicWeaponPartCircularPool()
        return $this
    }
    [void] init_1($basicWeaponPartFactoryInterface) {
        $this.basicWeaponPart = $basicWeaponPartFactoryInterface.getInstance_0()
    }
    [object] getInstance_4($sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship) {
        $this.basicWeaponPart.init_4($sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship)
        return $this.basicWeaponPart
        return $null
    }
}


