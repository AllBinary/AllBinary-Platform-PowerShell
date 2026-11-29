# Generated Code Do Not Modify
# package org.allbinary.game.collision.layer

class AllBinaryCollisionManager : JObject {
    static [object] $allBinaryCollisionManager = $null

    static AllBinaryCollisionManager() {
        [AllBinaryCollisionManager]::allBinaryCollisionManager = [AllBinaryCollisionManager]::new().jinit_AllBinaryCollisionManager_0()
    }

    [void] initFields_AllBinaryCollisionManager() {
    }
    [object] jinit_AllBinaryCollisionManager_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryCollisionManager()
        return $this
    }
    static [object] getInstance_0() {
        return [AllBinaryCollisionManager]::allBinaryCollisionManager
        return $null
    }
    [void] process_3($layerManager, $collidableInterfaceCompositeInterface, $startIndex) {
        $size = $layerManager.getSize_0()
        $index = [JR]::i32($startIndex + 1)
        for (; ($index -lt $size); $index++) {
            $collidableInterfaceCompositeInterface2 = $layerManager.getLayerAt_1($index)
            $this.collide_3($layerManager, $collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2)
        }
    }
    [void] collide_3($layerManager, $collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2) {
        $collidableBase2 = $collidableInterfaceCompositeInterface2.getCollidableInferface_0()
        $collidableBase = $collidableInterfaceCompositeInterface.getCollidableInferface_0()
        if ($collidableBase2.isCollidable_1($collidableInterfaceCompositeInterface)) {
            if ($collidableBase.isCollisionInterface_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2)) {
                $collidableBase.collideInterface_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2)
                $collidableBase2.collideInterface_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface)
            }
        }
    }
}


