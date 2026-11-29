# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class BasicConstantVelocityMovement : Movement {
    static [string] $jinterfaces = ' VelocityInterfaceCompositeInterface '
    [object] $velocityProperties = $null
    [object] $speedBasicDecimal = $null
    [object] $axisMathVectorUtil = $null

    [void] initFields_BasicConstantVelocityMovement() {
        $this.speedBasicDecimal = [BasicDecimal]::ZERO_BIGDECIMAL
        $this.axisMathVectorUtil = [AxisMathVectorUtil]::getInstance_0()
    }
    [object] jinit_BasicConstantVelocityMovement_2($basicDecimal, $velocityProperties_l) {
        $this.jinit_Movement_0()
        $this.initFields_BasicConstantVelocityMovement()
        $this.setSpeedBasicDecimal_1($basicDecimal)
        $this.velocityProperties = $velocityProperties_l
        return $this
    }
    [void] init_3($speedBasicDecimal_l, $angle, $otherAngle) {
        $this.speedBasicDecimal = $speedBasicDecimal_l
        $angleFactory = [AngleFactory]::getInstance_0()
        $this.velocityProperties.setVelocityWithBigDecimal_3($speedBasicDecimal_l, $angleFactory.getAt_1($angle), $angleFactory.getAt_1($otherAngle))
    }
    [void] moveOutsideRadius_4($layer, $radius, $angle, $otherAngle) {
        $scaleFactorValue = $this.speedBasicDecimal.getScaledFactorValue_0()
        $xVector = [JR]::i32(([JR]::ldiv($this.axisMathVectorUtil.calculateX_2($radius, $angle), [long]($scaleFactorValue))))
        $yVector = [JR]::i32(([JR]::ldiv($this.axisMathVectorUtil.calculateY_2($radius, $angle), [long]($scaleFactorValue))))
        $zVector = [JR]::i32(([JR]::ldiv($this.axisMathVectorUtil.calculateZ_2($radius, $otherAngle), [long]($scaleFactorValue))))
        $layer.moveDXYZ_3($xVector, $yVector, $zVector)
    }
    [void] process_1($layer) {
        $layer.moveDXYZ_3($this.velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0(), $this.velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0(), $this.velocityProperties.getVelocityZBasicDecimalP_0().getScaled_0())
    }
    [object] toString_0() {
        return $this.velocityProperties.toString_0()
        return $null
    }
    [void] stop_0() {
        $this.velocityProperties.zero_0()
    }
    [object] getVelocityProperties_0() {
        return $this.velocityProperties
        return $null
    }
    [void] setVelocityProperties_1($velocityProperties_l) {
        $this.velocityProperties = $velocityProperties_l
    }
    [void] setSpeedBasicDecimal_1($speedBasicDecimal_l) {
        $this.speedBasicDecimal = $speedBasicDecimal_l
    }
    [object] getSpeedBasicDecimal_0() {
        return $this.speedBasicDecimal
        return $null
    }
}


