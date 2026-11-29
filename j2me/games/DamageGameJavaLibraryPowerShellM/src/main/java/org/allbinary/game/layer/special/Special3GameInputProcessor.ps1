# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class Special3GameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_Special3GameInputProcessor() {
    }
    [object] jinit_Special3GameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_Special3GameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.special3_2($allbinaryLayerManager, $gameKeyEvent)
    }
}


