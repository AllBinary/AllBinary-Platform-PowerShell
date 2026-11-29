# Generated Code Do Not Modify
# package org.allbinary.game.collision.layer

class CollidableInterfaceLayerProcessor : LayerProcessor {

    [void] initFields_CollidableInterfaceLayerProcessor() {
    }
    [object] jinit_CollidableInterfaceLayerProcessor_0() {
        $this.jinit_LayerProcessor_1([CollidableInterfaceLayerManager]::new().jinit_CollidableInterfaceLayerManager_0())
        $this.initFields_CollidableInterfaceLayerProcessor()
        return $this
    }
    [void] processAt_3($allBinaryLayerManager, $layerInterface, $index) {
        $collidableInterfaceCompositeInterface = $layerInterface
        if ($collidableInterfaceCompositeInterface.getCollidableInferface_0().isCollidable_1($collidableInterfaceCompositeInterface)) {
            [AllBinaryCollisionManager]::getInstance_0().process_3($this.getLayerManager_0(), $collidableInterfaceCompositeInterface, $index)
        }
    }
    [object] isProcessorLayer_1($layerInterface) {
        if ($layerInterface.implmentsCollidableInterface_0()) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


