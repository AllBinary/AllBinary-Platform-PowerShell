# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialAnalogLeftGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialAnalogLeftGameInputProcessor() {
    }
    [object] jinit_SpecialAnalogLeftGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialAnalogLeftGameInputProcessor()
        return $this
    }
    [void] processAnalog_3($allbinaryLayerManager, $gameKeyEvent, $xAnalogValue) {
        $this.collidableDestroyableDamageableLayer.leftAnalog_1($xAnalogValue)
    }
}


