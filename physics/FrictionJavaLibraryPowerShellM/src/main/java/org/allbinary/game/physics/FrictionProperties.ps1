# Generated Code Do Not Modify
# package org.allbinary.game.physics

class FrictionProperties : JObject {

    [void] initFields_FrictionProperties() {
    }
    [object] jinit_FrictionProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_FrictionProperties()
        return $this
    }
    [void] friction_2($velocityProperties, $nominator) {
        [DragVelocityBehavior]::instance.reduce_3($velocityProperties, $nominator, [FrictionData]::getFrictionDenominator_0())
    }
}


