# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class Special1GameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_Special1GameInputProcessor() {
    }
    [object] jinit_Special1GameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_Special1GameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.special1_2($allbinaryLayerManager, $gameKeyEvent)
    }
}


