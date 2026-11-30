# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine

class MineCountedPickedUpLayerInterfaceFactory : CountedPickedUpLayerInterfaceFactory {
    [object] $weaponLayerCircularStaticPool = $null
    [object] $weaponProperties = $null
    [object] $smallIntegerSingletonFactory = $null
    static [object] $pickedUpLayerInterfaceFactoryInterface = $null

    static MineCountedPickedUpLayerInterfaceFactory() {
        [MineCountedPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface = [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY
    }

    [void] initFields_MineCountedPickedUpLayerInterfaceFactory() {
        $this.weaponLayerCircularStaticPool = [MineLayerCircularStaticPool]::getInstance_0()
        $this.weaponProperties = [WeaponProperties]::new().jinit_WeaponProperties_5((-1L), (-1L), 0, 8000, [JR]::i16(10))
        $this.smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
    }
    static [void] init_0() {
        [MineCountedPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface = [MineCountedPickedUpLayerInterfaceFactory]::new().jinit_MineCountedPickedUpLayerInterfaceFactory_0()
    }
    [object] jinit_MineCountedPickedUpLayerInterfaceFactory_0() {
        $this.jinit_CountedPickedUpLayerInterfaceFactory_3([PickedUpLayerTypeFactory]::getInstance_0().MINE, [IconLayerFactory]::getInstance_3([FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([MineWeaponResources]::getInstance_0().DROP_ICON_RESOURCE).getInstance_1(0), 10, 10), [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([MineWeaponResources]::getInstance_0().DROP_RESOURCE).getInstance_1(0))
        $this.initFields_MineCountedPickedUpLayerInterfaceFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [MineCountedPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface
        return $null
    }
    [object] getTotal_0() {
        return 3
        return $null
    }
    [object] getNextInstance_4($hashtable, $x, $y, $z) {
        $sourceLayerInterface = $hashtable.get_1($this.smallIntegerSingletonFactory.getAt_1(0))
        $angle = $hashtable.get_1($this.smallIntegerSingletonFactory.getAt_1(1))
        $scoreableInterface = $sourceLayerInterface
        return $this.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8($sourceLayerInterface, $x, $y, $z, [JR]::d2i($angle.intValue_0()), 0, $this.weaponProperties, $scoreableInterface)
        return $null
    }
}


