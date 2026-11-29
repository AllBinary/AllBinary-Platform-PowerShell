# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class Special5GameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_Special5GameInputProcessor() {
    }
    [object] jinit_Special5GameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_Special5GameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.special5_2($allbinaryLayerManager, $gameKeyEvent)
    }
}


