# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points

class Points30kPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory {
    static [string] $jinterfaces = ' PickupProcessorInterface '
    [object] $pool = $null
    static [object] $pickedUpLayerInterfaceFactoryInterface = $null

    static Points30kPickedUpLayerInterfaceFactory() {
        [Points30kPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface = [CountedPickedUpLayerInterfaceFactory]::NULL_COUNTED_PICKUP_LAYER_FACTORY
    }

    [void] initFields_Points30kPickedUpLayerInterfaceFactory() {
        $this.pool = [PointsLayerCircularStaticPool]::new().jinit_PointsLayerCircularStaticPool_2([PointsLayerFactory]::new().jinit_PointsLayerFactory_1([JR]::imul([GameConfigurationUtil]::getInstance_0().getCompetitionValue_0(), 30000)), 1)
    }
    static [void] init_0() {
        [Points30kPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface = [Points30kPickedUpLayerInterfaceFactory]::new().jinit_Points30kPickedUpLayerInterfaceFactory_0()
    }
    [object] jinit_Points30kPickedUpLayerInterfaceFactory_0() {
        $this.jinit_PickedUpLayerInterfaceFactory_3([PickedUpLayerTypeFactory]::getInstance_0().POINTS, [IconLayerFactory]::getInstance_3([FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([PointsResources]::getInstance_0().RESOURCE_3).getInstance_1(0), 10, 10), [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([PointsResources]::getInstance_0().RESOURCE_3).getInstance_1(0))
        $this.initFields_Points30kPickedUpLayerInterfaceFactory()
        return $this
    }
    [object] getTotal_0() {
        return 1
        return $null
    }
    static [object] getInstance_0() {
        return [Points30kPickedUpLayerInterfaceFactory]::pickedUpLayerInterfaceFactoryInterface
        return $null
    }
    [void] process_1($sourceLayerInterface) {
        $this.pool.visit_1($sourceLayerInterface)
    }
}


