# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health

class HealPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory {
    static [string] $jinterfaces = ' PickupProcessorInterface '
    [object] $pool = $null
    static [object] $pickedUpLayerInterfaceFactoryInterface = $null

    static HealPickedUpLayerInterfaceFactory() {
        [HealPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface = [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY
    }

    [void] initFields_HealPickedUpLayerInterfaceFactory() {
        $this.pool = [HealLayerCircularStaticPool]::new().jinit_HealLayerCircularStaticPool_2([HealLayerFactory]::new().jinit_HealLayerFactory_0(), 1)
    }
    static [void] init_0() {
        [HealPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface = [HealPickedUpLayerInterfaceFactory]::new().jinit_HealPickedUpLayerInterfaceFactory_0()
    }
    [object] jinit_HealPickedUpLayerInterfaceFactory_0() {
        $this.jinit_PickedUpLayerInterfaceFactory_3([PickedUpLayerTypeFactory]::getInstance_0().HEAL, [IconLayerFactory]::getInstance_3([FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([HealthResources]::getInstance_0().RESOURCE).getInstance_1(0), 10, 10), [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([HealthResources]::getInstance_0().RESOURCE).getInstance_1(0))
        $this.initFields_HealPickedUpLayerInterfaceFactory()
        return $this
    }
    [object] getTotal_0() {
        return 1
        return $null
    }
    static [object] getInstance_0() {
        return [HealPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface
        return $null
    }
    [void] process_1($sourceLayerInterface) {
        $this.pool.visit_1($sourceLayerInterface)
    }
}


