# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class PreciseConstantVelocityMovement : BasicConstantVelocityMovement {
    [object] $accumulatedX = 0
    [object] $accumulatedY = 0
    [object] $accumulatedZ = 0
    [object] $factorValue = 0

    [void] initFields_PreciseConstantVelocityMovement() {
        $this.factorValue = [ScaleFactorFactory]::getInstance_0().DEFAULT_SCALE_VALUE
    }
    [object] jinit_PreciseConstantVelocityMovement_2($basicDecimal, $velocityProperties_l) {
        $this.jinit_BasicConstantVelocityMovement_2($basicDecimal, $velocityProperties_l)
        $this.initFields_PreciseConstantVelocityMovement()
        return $this
    }
    [void] init_3($speedBasicDecimal_l, $angle, $otherAngle) {
    }
    [void] process_1($layer) {
        $mathUtil = [MathUtil]::getInstance_0()
        $velocityProperties_l = $this.getVelocityProperties_0()
        $this.accumulatedX = [JR]::i32(([JR]::i64([long]($this.accumulatedX) + $velocityProperties_l.getVelocityXBasicDecimalP_0().getUnscaled_0())))
        $this.accumulatedY = [JR]::i32(([JR]::i64([long]($this.accumulatedY) + $velocityProperties_l.getVelocityYBasicDecimalP_0().getUnscaled_0())))
        $this.accumulatedZ = [JR]::i32(([JR]::i64([long]($this.accumulatedZ) + $velocityProperties_l.getVelocityZBasicDecimalP_0().getUnscaled_0())))
        $layer.moveDXYZ_3([JR]::idiv($this.accumulatedX, $this.factorValue), [JR]::idiv($this.accumulatedY, $this.factorValue), [JR]::idiv($this.accumulatedZ, $this.factorValue))
        if (($mathUtil.abs_1($this.accumulatedX) -gt $this.factorValue)) {
            $this.accumulatedX = 0
        }
        if (($mathUtil.abs_1($this.accumulatedY) -gt $this.factorValue)) {
            $this.accumulatedY = 0
        }
        if (($mathUtil.abs_1($this.accumulatedZ) -gt $this.factorValue)) {
            $this.accumulatedZ = 0
        }
    }
}


