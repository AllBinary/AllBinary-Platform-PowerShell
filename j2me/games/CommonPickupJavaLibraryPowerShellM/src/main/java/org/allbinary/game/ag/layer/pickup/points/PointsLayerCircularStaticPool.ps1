# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points

class PointsLayerCircularStaticPool : AllBinaryLayerCircularPool {

    [void] initFields_PointsLayerCircularStaticPool() {
    }
    [object] jinit_PointsLayerCircularStaticPool_2($allbinaryLayerFactoryInterface, $total) {
        $this.jinit_AllBinaryLayerCircularPool_0()
        $this.initFields_PointsLayerCircularStaticPool()
        ([AllBinaryLayerCircularPool]$this).initAllBinaryLayerCircularPool_2($allbinaryLayerFactoryInterface, $total)
        return $this
    }
    [void] visit_1($sourceLayerInterface) {
        $pointsLayer = $this.getNextInstance_0()
        $scoreableInterface = $sourceLayerInterface
        $pointsLayer.visit_1($scoreableInterface)
    }
}


