# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

class WeaponLayerArrayLayerCircularStaticPool : JObject {
    [object] $MAX = 0
    [object] $circularIndexUtil = $null
    [object] $WEAPONLAYER_ARRAY = $null
    [object] $TWO_WEAPONLAYER_ARRAY = $null
    [object] $THREE_WEAPONLAYER_ARRAY = $null
    static [object] $instance = $null

    static WeaponLayerArrayLayerCircularStaticPool() {
        [WeaponLayerArrayLayerCircularStaticPool]::instance = [WeaponLayerArrayLayerCircularStaticPool]::new().jinit_WeaponLayerArrayLayerCircularStaticPool_0()
    }

    [void] initFields_WeaponLayerArrayLayerCircularStaticPool() {
        $this.MAX = 5
        $this.circularIndexUtil = [CircularIndexUtil]::createInstance_1($this.MAX)
        $this.WEAPONLAYER_ARRAY = [object[]]::new([JR]::imul($this.MAX, 2))
        $this.TWO_WEAPONLAYER_ARRAY = [object[]]::new($this.MAX)
        $this.THREE_WEAPONLAYER_ARRAY = [object[]]::new($this.MAX)
    }

    [object] jinit_WeaponLayerArrayLayerCircularStaticPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_WeaponLayerArrayLayerCircularStaticPool()
        return $this
    }
    static [object] getInstance_0() {
        return [WeaponLayerArrayLayerCircularStaticPool]::instance
        return $null
    }
    [void] init_0() {
        $index = 0
        for (; ($index -lt $this.MAX); $index++) {
            $this.WEAPONLAYER_ARRAY[$index] = [object[]]::new(1)
            $this.TWO_WEAPONLAYER_ARRAY[$index] = [object[]]::new(2)
            $this.THREE_WEAPONLAYER_ARRAY[$index] = [object[]]::new(3)
        }
        $this.WEAPONLAYER_ARRAY = $this.WEAPONLAYER_ARRAY
        $this.TWO_WEAPONLAYER_ARRAY = $this.TWO_WEAPONLAYER_ARRAY
        $this.THREE_WEAPONLAYER_ARRAY = $this.THREE_WEAPONLAYER_ARRAY
    }
    [object] getWeaponLayerArrays_1($size) {
        if (($size -eq 1)) {
            return $this.WEAPONLAYER_ARRAY
        } elseif (($size -eq 2)) {
            return $this.TWO_WEAPONLAYER_ARRAY
        } elseif (($size -eq 3)) {
            return $this.THREE_WEAPONLAYER_ARRAY
        }
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getInstanceArray_1($size) {
        $weaponLayerArray = $this.getWeaponLayerArrays_1($size)[$this.circularIndexUtil.getIndex_0()]
        $this.circularIndexUtil.next_0()
        return $weaponLayerArray
        return $null
    }
}


