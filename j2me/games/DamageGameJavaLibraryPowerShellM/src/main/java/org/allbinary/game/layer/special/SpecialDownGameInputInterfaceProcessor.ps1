# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialDownGameInputInterfaceProcessor : SpecialGameInputInterfaceProcessor {

    [void] initFields_SpecialDownGameInputInterfaceProcessor() {
    }
    [object] jinit_SpecialDownGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer) {
        $this.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer)
        $this.initFields_SpecialDownGameInputInterfaceProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.specialGameInputInterface.down_0()
    }
}


