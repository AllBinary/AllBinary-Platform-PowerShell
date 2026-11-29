# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialAnalogRightTriggerGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialAnalogRightTriggerGameInputProcessor() {
    }
    [object] jinit_SpecialAnalogRightTriggerGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialAnalogRightTriggerGameInputProcessor()
        return $this
    }
    [void] processAnalog_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue) {
        $this.collidableDestroyableDamageableLayer.rightTrigger_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue)
    }
}


