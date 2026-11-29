# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class ConstantVelocityNotifyViewChangeMovement : Movement {
    [object] $basicVelocityProperties = $null
    [object] $speedBasicDecimal = $null
    [object] $axisMathVectorUtil = $null

    [void] initFields_ConstantVelocityNotifyViewChangeMovement() {
        $this.axisMathVectorUtil = [AxisMathVectorUtil]::getInstance_0()
    }
    [object] jinit_ConstantVelocityNotifyViewChangeMovement_0() {
        $this.jinit_Movement_0()
        $this.initFields_ConstantVelocityNotifyViewChangeMovement()
        $this.speedBasicDecimal = [BasicDecimal]::ZERO_BIGDECIMAL
        $this.basicVelocityProperties = [BasicVelocityProperties]::new().jinit_BasicVelocityProperties_0()
        return $this
    }
    [void] init_3($speedBasicDecimal_l, $angle, $otherAngle) {
        $this.speedBasicDecimal = $speedBasicDecimal_l
        $angleFactory = [AngleFactory]::getInstance_0()
        $this.basicVelocityProperties.setVelocityWithBigDecimal_3($speedBasicDecimal_l, $angleFactory.getAt_1($angle), $angleFactory.getAt_1($otherAngle))
    }
    [void] moveOutsideRadius_4($layer, $radius, $angle, $otherAngle) {
        $scaleFactorValue = $this.speedBasicDecimal.getScaledFactorValue_0()
        $xVector = [JR]::i32(([JR]::ldiv($this.axisMathVectorUtil.calculateX_2($radius, $angle), [long]($scaleFactorValue))))
        $yVector = [JR]::i32(([JR]::ldiv($this.axisMathVectorUtil.calculateY_2($radius, $angle), [long]($scaleFactorValue))))
        $zVector = [JR]::i32(([JR]::ldiv($this.axisMathVectorUtil.calculateZ_2($radius, $otherAngle), [long]($scaleFactorValue))))
        $layer.moveDXYZ_3($xVector, $yVector, $zVector)
    }
    [void] process_1($layer) {
        $x = $this.basicVelocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()
        $y = $this.basicVelocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()
        $z = $this.basicVelocityProperties.getVelocityZBasicDecimalP_0().getScaled_0()
        $layer.moveDXYZ_3($x, $y, $z)
        if (((($x -ne 0) -or ($y -ne 0)) -or ($z -ne 0))) {
            $layer.onViewPositionChangeEvent_0()
        }
    }
    [void] stop_0() {
        $this.basicVelocityProperties.zero_0()
    }
}


