# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialLeftGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialLeftGameInputProcessor() {
    }
    [object] jinit_SpecialLeftGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialLeftGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.left_0()
    }
}


