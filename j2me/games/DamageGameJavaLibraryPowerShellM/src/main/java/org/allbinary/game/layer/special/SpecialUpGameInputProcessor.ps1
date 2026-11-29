# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialUpGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialUpGameInputProcessor() {
    }
    [object] jinit_SpecialUpGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialUpGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.up_0()
    }
}


