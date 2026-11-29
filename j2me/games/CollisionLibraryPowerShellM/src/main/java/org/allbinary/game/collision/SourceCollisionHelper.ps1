# Generated Code Do Not Modify
# package org.allbinary.game.collision

class SourceCollisionHelper : CollisionHelper {

    [void] initFields_SourceCollisionHelper() {
    }
    [object] jinit_SourceCollisionHelper_1($layerInterface) {
        $this.jinit_CollisionHelper_1($layerInterface)
        $this.initFields_SourceCollisionHelper()
        return $this
    }
    [object] isCollidable_1($layerInterface) {
        if ((-not [JR]::eq($this.sourceLayerInterface, $layerInterface))) {
            return $true
        }
        return $false
        return $null
    }
}


