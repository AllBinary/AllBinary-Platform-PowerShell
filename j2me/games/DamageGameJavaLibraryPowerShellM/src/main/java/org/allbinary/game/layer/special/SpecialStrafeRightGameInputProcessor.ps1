# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialStrafeRightGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialStrafeRightGameInputProcessor() {
    }
    [object] jinit_SpecialStrafeRightGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialStrafeRightGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.strafeRight_0()
    }
}


