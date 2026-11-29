# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialLeftGameInputInterfaceProcessor : SpecialGameInputInterfaceProcessor {

    [void] initFields_SpecialLeftGameInputInterfaceProcessor() {
    }
    [object] jinit_SpecialLeftGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer) {
        $this.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer)
        $this.initFields_SpecialLeftGameInputInterfaceProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.specialGameInputInterface.left_0()
    }
}


