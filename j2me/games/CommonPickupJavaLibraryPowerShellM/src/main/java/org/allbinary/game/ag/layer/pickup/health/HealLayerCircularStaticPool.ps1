# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.health

class HealLayerCircularStaticPool : AllBinaryLayerCircularPool {

    [void] initFields_HealLayerCircularStaticPool() {
    }
    [object] jinit_HealLayerCircularStaticPool_2($allbinaryLayerFactoryInterface, $total) {
        $this.jinit_AllBinaryLayerCircularPool_0()
        $this.initFields_HealLayerCircularStaticPool()
        ([AllBinaryLayerCircularPool]$this).initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total)
        return $this
    }
    [void] visit_1($sourceLayerInterface) {
        $healLayer = $this.getNextInstance_0()
        $healthInterfaceCompositeInterface = $sourceLayerInterface
        $healthInterface = $healthInterfaceCompositeInterface.getHealthInterface_0()
        $healLayer.visit_1($healthInterface)
    }
}


