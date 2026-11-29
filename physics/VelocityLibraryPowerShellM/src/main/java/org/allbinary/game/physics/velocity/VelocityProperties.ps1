# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity

class VelocityProperties : BasicVelocityProperties {
    static [string] $jinterfaces = ' VelocityInterface '
    [object] $maxForwardVelocity = 0
    [object] $maxReverseVelocity = 0
    static [object] $NULL_VELOCITY_PROPERTIES = $null

    static VelocityProperties() {
        [VelocityProperties]::NULL_VELOCITY_PROPERTIES = [VelocityProperties]::new().jinit_VelocityProperties_2(0, 0)
    }

    [void] initFields_VelocityProperties() {
    }
    [object] jinit_VelocityProperties_2($maxForwardVelocity_l, $maxReverseVelocity_l) {
        $this.jinit_BasicVelocityProperties_0()
        $this.initFields_VelocityProperties()
        $this.setMaxForwardVelocity_1($maxForwardVelocity_l)
        $this.setMaxReverseVelocity_1($maxReverseVelocity_l)
        return $this
    }
    [object] getMaxForwardVelocity_0() {
        return $this.maxForwardVelocity
        return $null
    }
    [void] setMaxForwardVelocity_1($maxForwardVelocity_l) {
        $this.maxForwardVelocity = $maxForwardVelocity_l
    }
    [object] getMaxReverseVelocity_0() {
        return $this.maxReverseVelocity
        return $null
    }
    [void] setMaxReverseVelocity_1($maxReverseVelocity_l) {
        $this.maxReverseVelocity = $maxReverseVelocity_l
    }
    [void] limitMaxXYForwardVelocity_0() {
        $this.limitMaxXYVelocity_1($this.getMaxForwardVelocity_0())
    }
    [void] limitMaxXYReverseVelocity_0() {
        $this.limitMaxXYVelocity_1($this.getMaxReverseVelocity_0())
    }
    [void] limitMaxYForwardVelocity_0() {
        $this.limitMaxYVelocity_1($this.getMaxForwardVelocity_0())
    }
    [void] limitMaxYReverseVelocity_0() {
        $this.limitMaxYVelocity_1($this.getMaxReverseVelocity_0())
    }
    [void] limitMaxXForwardVelocity_0() {
        $this.limitMaxXVelocity_1($this.getMaxForwardVelocity_0())
    }
    [void] limitMaxXReverseVelocity_0() {
        $this.limitMaxXVelocity_1($this.getMaxReverseVelocity_0())
    }
    [object] isOverXYMaxForwardVelocity_0() {
        return $this.isOverXYMaxVelocity_1($this.getMaxForwardVelocity_0())
        return $null
    }
    [object] isOverXYMaxReverseVelocity_0() {
        return $this.isOverXYMaxVelocity_1($this.getMaxReverseVelocity_0())
        return $null
    }
    [void] limitXYToForwardAndReverseMaxVelocity_0() {
        $this.limitMaxXYForwardVelocity_0()
        $this.limitMaxXYReverseVelocity_0()
    }
    [void] limitMaxXYVelocity_1($maxVelocity) {
        $this.limitMaxXVelocity_1($maxVelocity)
        $this.limitMaxYVelocity_1($maxVelocity)
    }
    [void] limitMaxPositiveYVelocity_1($maxVelocity) {
        if (($this.velocityYBasicDecimal.getUnscaled_0() -gt [long]($maxVelocity))) {
            $this.velocityYBasicDecimal.setint_1($maxVelocity)
        }
    }
    [void] limitMaxNegativeYVelocity_1($maxVelocity) {
        if (($this.velocityYBasicDecimal.getUnscaled_0() -lt [long]([JR]::i32(-$maxVelocity)))) {
            $this.velocityYBasicDecimal.setint_1([JR]::i32(-$maxVelocity))
        }
    }
    [void] limitMaxYVelocity_1($maxVelocity) {
        $this.limitMaxPositiveYVelocity_1($maxVelocity)
        $this.limitMaxNegativeYVelocity_1($maxVelocity)
    }
    [void] limitMaxXVelocity_1($maxVelocity) {
        if (($this.velocityXBasicDecimal.getUnscaled_0() -gt [long]($maxVelocity))) {
            $this.velocityXBasicDecimal.setint_1($maxVelocity)
        }
        if (($this.velocityXBasicDecimal.getUnscaled_0() -lt [long]([JR]::i32(-$maxVelocity)))) {
            $this.velocityXBasicDecimal.setint_1([JR]::i32(-$maxVelocity))
        }
    }
    [object] isOverXYMaxVelocity_1($maxVelocity) {
        if (($this.velocityXBasicDecimal.getUnscaled_0() -gt [long]($maxVelocity))) {
            return $true
        }
        if (($this.velocityXBasicDecimal.getUnscaled_0() -lt [long]([JR]::i32(-$maxVelocity)))) {
            return $true
        }
        if (($this.velocityYBasicDecimal.getUnscaled_0() -gt [long]($maxVelocity))) {
            return $true
        }
        if (($this.velocityYBasicDecimal.getUnscaled_0() -lt [long]([JR]::i32(-$maxVelocity)))) {
            return $true
        }
        return $false
        return $null
    }
    [void] setVelocityi_3($magnitude, $angle, $otherAngle) {
        ([BasicVelocityProperties]$this).setVelocityi_3($magnitude, $angle, $otherAngle)
        $this.limitXYToForwardAndReverseMaxVelocity_0()
    }
    [void] addVelocityi_3($magnitude, $angle, $otherAngle) {
        ([BasicVelocityProperties]$this).addVelocityi_3($magnitude, $angle, $otherAngle)
        $this.limitXYToForwardAndReverseMaxVelocity_0()
    }
}


