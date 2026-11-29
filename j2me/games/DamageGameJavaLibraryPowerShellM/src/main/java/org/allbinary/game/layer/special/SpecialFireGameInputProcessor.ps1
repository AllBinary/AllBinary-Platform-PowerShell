# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialFireGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialFireGameInputProcessor() {
    }
    [object] jinit_SpecialFireGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialFireGameInputProcessor()
        return $this
    }
    [void] processEvent_2($allbinaryLayerManager, $gameKeyEvent) {
        $this.collidableDestroyableDamageableLayer.fire_2($allbinaryLayerManager, $gameKeyEvent)
    }
}


