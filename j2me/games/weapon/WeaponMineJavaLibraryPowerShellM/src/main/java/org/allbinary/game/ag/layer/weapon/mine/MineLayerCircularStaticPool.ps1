# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine

class MineLayerCircularStaticPool : JObject {
    static [object] $WEAPON_LAYER_CIRCULAR_STATIC_POOL = $null

    static MineLayerCircularStaticPool() {
        [MineLayerCircularStaticPool]::WEAPON_LAYER_CIRCULAR_STATIC_POOL = [WeaponLayerCircularPool]::new().jinit_WeaponLayerCircularPool_0()
    }

    [void] initFields_MineLayerCircularStaticPool() {
    }

    [object] jinit_MineLayerCircularStaticPool_0() {
        $this.jinit_JObject_0()
        $this.initFields_MineLayerCircularStaticPool()
        return $this
    }
    static [void] init_1($viewPositionFactoryInterface) {
        [MineCountedPickedUpLayerInterfaceFactory]::init_0()
        [MineLayerCircularStaticPool]::WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool_2([MineLayerFactory]::new().jinit_MineLayerFactory_1($viewPositionFactoryInterface), 20)
    }
    static [object] getInstance_0() {
        return [MineLayerCircularStaticPool]::WEAPON_LAYER_CIRCULAR_STATIC_POOL
        return $null
    }
}


