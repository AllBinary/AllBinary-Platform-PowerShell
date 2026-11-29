# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialAnalogLeftTriggerGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialAnalogLeftTriggerGameInputProcessor() {
    }
    [object] jinit_SpecialAnalogLeftTriggerGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialAnalogLeftTriggerGameInputProcessor()
        return $this
    }
    [void] processAnalog_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue) {
        $this.collidableDestroyableDamageableLayer.leftTrigger_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue)
    }
}


