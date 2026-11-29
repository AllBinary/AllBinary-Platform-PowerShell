# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.life

class LifeLayerCircularStaticPool : AllBinaryLayerCircularPool {

    [void] initFields_LifeLayerCircularStaticPool() {
    }
    [object] jinit_LifeLayerCircularStaticPool_2($allbinaryLayerFactoryInterface, $total) {
        $this.jinit_AllBinaryLayerCircularPool_0()
        $this.initFields_LifeLayerCircularStaticPool()
        ([AllBinaryLayerCircularPool]$this).initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total)
        return $this
    }
    [void] visit_1($sourceLayerInterface) {
        $lifeLayer = $this.getNextInstance_0()
        $lifeInterfaceCompositeInterface = $sourceLayerInterface
        $lifeInterface = $lifeInterfaceCompositeInterface.getLifeInterface_0()
        $lifeLayer.visit_1($lifeInterface)
    }
}


