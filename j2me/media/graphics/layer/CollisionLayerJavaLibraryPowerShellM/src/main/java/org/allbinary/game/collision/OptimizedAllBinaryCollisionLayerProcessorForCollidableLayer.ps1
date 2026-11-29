# Generated Code Do Not Modify
# package org.allbinary.game.collision

class OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer : LayerProcessor {

    [void] initFields_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer() {
    }
    [object] jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0() {
        $this.jinit_LayerProcessor_1([OptimizedAllBinaryCollisionLayerManager]::new().jinit_OptimizedAllBinaryCollisionLayerManager_0())
        $this.initFields_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer()
        return $this
    }
    [void] processAt_3($allBinaryLayerManager, $layerInterface, $startIndex) {
        $collidableInterfaceCompositeInterface = $layerInterface
        $collidableBase = $collidableInterfaceCompositeInterface.getCollidableInferface_0()
        if ($collidableBase.isCollidable_1($collidableInterfaceCompositeInterface)) {
            $layerManager_l = $this.getLayerManager_0()
            $size = $layerManager_l.getSize_0()
            $collidableInterfaceCompositeInterface2 = $null
            $collidableBase2 = $null
            $index = [JR]::i32($startIndex + 1)
            for (; ($index -lt $size); $index++) {
                $collidableInterfaceCompositeInterface2 = $layerManager_l.getLayerAt_1($index)
                $collidableBase2 = $collidableInterfaceCompositeInterface2.getCollidableInferface_0()
                if (($collidableBase2.isCollidable_1($collidableInterfaceCompositeInterface) -and $collidableBase.isCollision_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2))) {
                    $collidableBase.collide_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2)
                    $collidableBase2.collide_2($collidableInterfaceCompositeInterface2, $collidableInterfaceCompositeInterface)
                }
            }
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


