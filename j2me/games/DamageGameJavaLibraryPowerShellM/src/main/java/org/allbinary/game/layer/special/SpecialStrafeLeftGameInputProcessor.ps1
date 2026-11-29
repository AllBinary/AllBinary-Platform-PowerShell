# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialStrafeLeftGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialStrafeLeftGameInputProcessor() {
    }
    [object] jinit_SpecialStrafeLeftGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialStrafeLeftGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.strafeLeft_0()
    }
}


