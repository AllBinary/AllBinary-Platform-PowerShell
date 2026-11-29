# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialRightGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialRightGameInputProcessor() {
    }
    [object] jinit_SpecialRightGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialRightGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.right_0()
    }
}


