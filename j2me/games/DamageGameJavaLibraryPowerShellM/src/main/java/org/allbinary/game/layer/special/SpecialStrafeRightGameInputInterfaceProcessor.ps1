# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialStrafeRightGameInputInterfaceProcessor : SpecialGameInputInterfaceProcessor {

    [void] initFields_SpecialStrafeRightGameInputInterfaceProcessor() {
    }
    [object] jinit_SpecialStrafeRightGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer) {
        $this.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer)
        $this.initFields_SpecialStrafeRightGameInputInterfaceProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.specialGameInputInterface.strafeRight_0()
    }
}


