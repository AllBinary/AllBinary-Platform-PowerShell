# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity

class BasicVelocityProperties : JObject {
    static [string] $jinterfaces = ' BasicVelocityInterface '
    [object] $logUtil = $null
    [object] $velocityXBasicDecimal = $null
    [object] $velocityYBasicDecimal = $null
    [object] $velocityZBasicDecimal = $null
    [object] $axisMathVectorUtil = $null
    [object] $directionUtil = $null

    [void] initFields_BasicVelocityProperties() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.axisMathVectorUtil = [AxisMathVectorUtil]::getInstance_0()
        $this.directionUtil = [DirectionUtil]::getInstance_0()
    }
    [object] jinit_BasicVelocityProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicVelocityProperties()
        $this.velocityXBasicDecimal = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
        $this.velocityYBasicDecimal = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
        $this.velocityZBasicDecimal = [BasicDecimal]::new().jinit_BasicDecimal_1(0)
        return $this
    }
    [void] zero_0() {
        $this.velocityXBasicDecimal.setint_1(0)
        $this.velocityYBasicDecimal.setint_1(0)
        $this.velocityZBasicDecimal.setint_1(0)
    }
    [object] getVelocityXBasicDecimalP_0() {
        return $this.velocityXBasicDecimal
        return $null
    }
    [object] getVelocityYBasicDecimalP_0() {
        return $this.velocityYBasicDecimal
        return $null
    }
    [object] getVelocityZBasicDecimalP_0() {
        return $this.velocityZBasicDecimal
        return $null
    }
    [void] setVelocityWithBigDecimalAndDirection_3($magnitudeBasicDecimal, $direction, $otherDirection) {
        $angle = $this.directionUtil.getAngle_1($direction)
        $otherAngle = $this.directionUtil.getAngle_1($otherDirection)
        $this.setVelocityWithBigDecimal_3($magnitudeBasicDecimal, $angle, $otherAngle)
    }
    [void] setVelocityWithDirection_3($magnitude, $direction, $otherDirection) {
        $angle = $this.directionUtil.getAngle_1($direction)
        $otherAngle = $this.directionUtil.getAngle_1($otherDirection)
        $this.setVelocity_3($magnitude, $angle, $otherAngle)
    }
    [void] addVelocityWithBigDecimalAndDirection_3($magnitudeBasicDecimal, $direction, $otherDirection) {
        $angle = $this.directionUtil.getAngle_1($direction)
        $otherAngle = $this.directionUtil.getAngle_1($otherDirection)
        $this.addVelocityWithBigDecimal_3($magnitudeBasicDecimal, $angle, $otherAngle)
    }
    [void] addVelocityWithDirection_3($magnitude, $direction, $otherDirection) {
        $angle = $this.directionUtil.getAngle_1($direction)
        $otherAngle = $this.directionUtil.getAngle_1($otherDirection)
        $this.addVelocity_3($magnitude, $angle, $otherAngle)
    }
    [void] setVelocityWithBigDecimal_3($magnitudeBasicDecimal, $angle, $otherAngle) {
        $magnitude = $magnitudeBasicDecimal.getUnscaled_0()
        $this.setVelocity_3($magnitude, $angle, $otherAngle)
    }
    [void] addVelocityWithBigDecimal_3($magnitudeBasicDecimal, $angle, $otherAngle) {
        $magnitude = $magnitudeBasicDecimal.getUnscaled_0()
        $this.addVelocity_3($magnitude, $angle, $otherAngle)
    }
    [void] setVelocity_3($magnitude, $angle, $otherAngle) {
        $this.setVelocityi_3($magnitude, $angle.getValue_0(), $otherAngle.getValue_0())
    }
    [void] addVelocity_3($magnitude, $angle, $otherAngle) {
        $this.addVelocityi_3($magnitude, $angle.getValue_0(), $otherAngle.getValue_0())
    }
    [void] setVelocityi_3($magnitude, $angle, $otherAngle) {
        $xVector = ([JR]::ldiv($this.axisMathVectorUtil.calculateX_2($magnitude, $angle), [long]($this.velocityXBasicDecimal.getScaledFactorValue_0())))
        $yVector = ([JR]::ldiv($this.axisMathVectorUtil.calculateY_2($magnitude, $angle), [long]($this.velocityYBasicDecimal.getScaledFactorValue_0())))
        $zVector = ([JR]::ldiv($this.axisMathVectorUtil.calculateZ_2($magnitude, $otherAngle), [long]($this.velocityZBasicDecimal.getScaledFactorValue_0())))
        $this.velocityXBasicDecimal.setlong_1($xVector)
        $this.velocityYBasicDecimal.setlong_1($yVector)
        $this.velocityZBasicDecimal.setlong_1($zVector)
    }
    [void] addVelocityi_3($magnitude, $angle, $otherAngle) {
        $xVector = ([JR]::ldiv($this.axisMathVectorUtil.calculateX_2($magnitude, $angle), [long]($this.velocityXBasicDecimal.getScaledFactorValue_0())))
        $yVector = ([JR]::ldiv($this.axisMathVectorUtil.calculateY_2($magnitude, $angle), [long]($this.velocityYBasicDecimal.getScaledFactorValue_0())))
        $zVector = ([JR]::ldiv($this.axisMathVectorUtil.calculateZ_2($magnitude, $otherAngle), [long]($this.velocityZBasicDecimal.getScaledFactorValue_0())))
        $this.velocityXBasicDecimal.addlong_1($xVector)
        $this.velocityYBasicDecimal.addlong_1($yVector)
        $this.velocityZBasicDecimal.addlong_1($zVector)
    }
    [object] toString_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $positionStrings = [PositionStrings]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $stringBuffer.append_1('Velocity ')
        $stringBuffer.append_1($positionStrings.X_LABEL)
        $stringBuffer.append_1($stringUtil.toString_1($this.velocityXBasicDecimal))
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.Y_LABEL)
        $stringBuffer.append_1($stringUtil.toString_1($this.velocityYBasicDecimal))
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($positionStrings.Z_LABEL)
        $stringBuffer.append_1($stringUtil.toString_1($this.velocityZBasicDecimal))
        return $stringBuffer.toString_0()
        return $null
    }
}


