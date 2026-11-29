# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialStrafeLeftGameInputInterfaceProcessor : SpecialGameInputInterfaceProcessor {

    [void] initFields_SpecialStrafeLeftGameInputInterfaceProcessor() {
    }
    [object] jinit_SpecialStrafeLeftGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer) {
        $this.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer)
        $this.initFields_SpecialStrafeLeftGameInputInterfaceProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.specialGameInputInterface.strafeLeft_0()
    }
}


