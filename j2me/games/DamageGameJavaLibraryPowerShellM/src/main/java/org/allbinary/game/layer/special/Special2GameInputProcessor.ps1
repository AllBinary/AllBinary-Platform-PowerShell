# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class Special2GameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_Special2GameInputProcessor() {
    }
    [object] jinit_Special2GameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_Special2GameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.special2_2($allbinaryLayerManager, $gameKeyEvent)
    }
}


