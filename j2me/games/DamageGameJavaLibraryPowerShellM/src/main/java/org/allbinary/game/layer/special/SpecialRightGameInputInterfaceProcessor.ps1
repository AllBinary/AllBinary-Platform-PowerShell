# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialRightGameInputInterfaceProcessor : SpecialGameInputInterfaceProcessor {

    [void] initFields_SpecialRightGameInputInterfaceProcessor() {
    }
    [object] jinit_SpecialRightGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer) {
        $this.jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer)
        $this.initFields_SpecialRightGameInputInterfaceProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.specialGameInputInterface.right_0()
    }
}


