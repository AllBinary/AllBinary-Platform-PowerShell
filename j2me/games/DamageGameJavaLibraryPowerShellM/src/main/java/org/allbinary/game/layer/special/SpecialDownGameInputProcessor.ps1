# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialDownGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialDownGameInputProcessor() {
    }
    [object] jinit_SpecialDownGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialDownGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.down_0()
    }
}


