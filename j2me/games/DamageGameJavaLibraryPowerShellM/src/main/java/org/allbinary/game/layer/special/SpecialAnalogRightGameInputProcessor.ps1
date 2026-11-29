# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

class SpecialAnalogRightGameInputProcessor : SpecialGameInputProcessor {

    [void] initFields_SpecialAnalogRightGameInputProcessor() {
    }
    [object] jinit_SpecialAnalogRightGameInputProcessor_1($collidableDestroyableDamageableLayer_l) {
        $this.jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer_l)
        $this.initFields_SpecialAnalogRightGameInputProcessor()
        return $this
    }
    [void] processAnalog_3($allbinaryLayerManager, $gameKeyEvent, $xAnalogValue) {
        $this.collidableDestroyableDamageableLayer.rightAnalog_1($xAnalogValue)
    }
}


