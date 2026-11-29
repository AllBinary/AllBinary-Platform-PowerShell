# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialFireGameInputInterfaceProcessor : SpecialGameInputInterfaceProcessor {

    [void] initFields_SpecialFireGameInputInterfaceProcessor() {
    }
    [object] jinit_SpecialFireGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer) {
        $this.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer)
        $this.initFields_SpecialFireGameInputInterfaceProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.specialGameInputInterface.fire_2($allbinaryLayerManager, $gameKeyEvent)
    }
}


