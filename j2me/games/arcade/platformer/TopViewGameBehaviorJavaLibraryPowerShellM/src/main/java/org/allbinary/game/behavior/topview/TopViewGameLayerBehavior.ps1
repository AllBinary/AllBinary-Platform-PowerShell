# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

class TopViewGameLayerBehavior : GameLayerBehavior {
    [object] $maxGravityActionIndex = 0
    [object] $isJumpAction = $false
    [object] $isJumpOver = $false
    [object] $isFallingWithoutJumpAttempt = $false
    [object] $gravityActionIndex = 0

    [void] initFields_TopViewGameLayerBehavior() {
        $this.isJumpAction = $true
        $this.isJumpOver = $false
        $this.isFallingWithoutJumpAttempt = $false
        $this.gravityActionIndex = 0
    }
    [object] jinit_TopViewGameLayerBehavior_1($maxGravityActionIndex_l) {
        $this.jinit_GameLayerBehavior_0()
        $this.initFields_TopViewGameLayerBehavior()
        $this.maxGravityActionIndex = $maxGravityActionIndex_l
        return $this
    }
    [void] gravity_0() {
        if (($this.gravityActionIndex -eq 0)) {
            $this.gravityActionIndex++
            $this.isFallingWithoutJumpAttempt = $true
        }
    }
    [void] land_1($velocityProperties) {
        $velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0)
        $this.landReset_0()
    }
    [void] landReset_0() {
        $this.gravityActionIndex = 0
        $this.isFallingWithoutJumpAttempt = $false
        $this.isJumpAction = $true
        $this.isJumpOver = $false
    }
    [void] up_4($velocityProperties, $acceleration, $jumpBehavior, $accelerationMultiplier) {
        if ((-not $this.isJumpOver)) {
            if (($this.gravityActionIndex -lt $this.maxGravityActionIndex)) {
                $acceleration2 = [JR]::imul([JR]::i32(-$acceleration.getForward_0()), $accelerationMultiplier)
                $velocityProperties.getVelocityYBasicDecimalP_0().addint_1($acceleration2)
                $velocityProperties.limitXYToForwardAndReverseMaxVelocity_0()
                $this.gravityActionIndex++
            } else {
            }
        } else {
        }
        if ($this.isJumpAction) {
            $jumpBehavior.process_0()
            $this.isJumpAction = $false
        }
    }
    [void] inputFrames_1($velocityProperties) {
        if ((($this.gravityActionIndex -gt 0) -and ($velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() -gt 0L))) {
            $this.isJumpOver = $true
        }
    }
}


