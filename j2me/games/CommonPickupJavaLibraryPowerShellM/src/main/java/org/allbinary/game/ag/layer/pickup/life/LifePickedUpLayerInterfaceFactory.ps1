# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life

class LifePickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory {
    static [string] $jinterfaces = ' PickupProcessorInterface '
    [object] $pool = $null
    static [object] $pickedUpLayerInterfaceFactoryInterface = $null

    static LifePickedUpLayerInterfaceFactory() {
        [LifePickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface = [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY
    }

    [void] initFields_LifePickedUpLayerInterfaceFactory() {
        $this.pool = [LifeLayerCircularStaticPool]::new().jinit_LifeLayerCircularStaticPool_2([LifeLayerFactory]::new().jinit_LifeLayerFactory_0(), 1)
    }
    static [void] init_0() {
        [LifePickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface = [LifePickedUpLayerInterfaceFactory]::new().jinit_LifePickedUpLayerInterfaceFactory_0()
    }
    [object] jinit_LifePickedUpLayerInterfaceFactory_0() {
        $this.jinit_PickedUpLayerInterfaceFactory_3([PickedUpLayerTypeFactory]::getInstance_0().LIFE, [IconLayerFactory]::getInstance_3([FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([LifeResources]::getInstance_0().RESOURCE).getInstance_1(0), 10, 10), [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([LifeResources]::getInstance_0().RESOURCE).getInstance_1(0))
        $this.initFields_LifePickedUpLayerInterfaceFactory()
        return $this
    }
    [object] getTotal_0() {
        return 1
        return $null
    }
    static [object] getInstance_0() {
        return [LifePickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface
        return $null
    }
    [void] process_1($sourceLayerInterface) {
        $this.pool.visit_1($sourceLayerInterface)
    }
}


