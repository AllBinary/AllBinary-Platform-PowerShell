# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialAnalogDownGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialAnalogDownGameInputProcessor() {
    }
    [object] jinit_SpecialAnalogDownGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialAnalogDownGameInputProcessor()
        return $this
    }
    [void] processAnalog_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue) {
        $this.collidableDestroyableDamageableLayer.downAnalog_1($yAnalogValue)
    }
}


