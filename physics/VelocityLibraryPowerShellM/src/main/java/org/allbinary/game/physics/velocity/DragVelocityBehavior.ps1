# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity

class DragVelocityBehavior : VelocityBehaviorBase {
    static [object] $instance = $null

    static DragVelocityBehavior() {
        [DragVelocityBehavior]::instance = [DragVelocityBehavior]::new().jinit_DragVelocityBehavior_0()
    }

    [void] initFields_DragVelocityBehavior() {
    }

    [object] jinit_DragVelocityBehavior_0() {
        $this.jinit_VelocityBehaviorBase_0()
        $this.initFields_DragVelocityBehavior()
        return $this
    }
    [void] reduce_3($velocityProperties, $nominator, $denominator) {
        if (($velocityProperties.getVelocityXBasicDecimalP_0().getUnscaled_0() -ne 0L)) {
            $basicDecimal = $velocityProperties.getVelocityXBasicDecimalP_0()
            $basicDecimal.multiplyint_1($nominator)
            $basicDecimal.divideint_1($denominator)
        }
        if (($velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() -ne 0L)) {
            $basicDecimal = $velocityProperties.getVelocityYBasicDecimalP_0()
            $basicDecimal.multiplyint_1($nominator)
            $basicDecimal.divideint_1($denominator)
        }
    }
    [void] reduceX_3($velocityProperties, $nominator, $denominator) {
        $basicDecimal = $velocityProperties.getVelocityXBasicDecimalP_0()
        if (($basicDecimal.getUnscaled_0() -ne 0L)) {
            $basicDecimal.multiplyint_1($nominator)
            $basicDecimal.divideint_1($denominator)
        }
    }
    [void] reduceY_3($velocityProperties, $nominator, $denominator) {
        if (($velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() -ne 0L)) {
            $basicDecimal = $velocityProperties.getVelocityYBasicDecimalP_0()
            $basicDecimal.multiplyint_1($nominator)
            $basicDecimal.divideint_1($denominator)
        }
    }
}


