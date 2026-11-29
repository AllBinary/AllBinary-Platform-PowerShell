# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class Special4GameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_Special4GameInputProcessor() {
    }
    [object] jinit_Special4GameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_Special4GameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.special4_2($allbinaryLayerManager, $gameKeyEvent)
    }
}


