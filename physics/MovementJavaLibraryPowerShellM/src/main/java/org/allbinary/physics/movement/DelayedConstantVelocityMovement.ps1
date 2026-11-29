# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class DelayedConstantVelocityMovement : BasicConstantVelocityMovement {
    [object] $timeDelayHelper = $null

    [void] initFields_DelayedConstantVelocityMovement() {
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(60)
    }
    [object] jinit_DelayedConstantVelocityMovement_2($basicDecimal, $velocityProperties_l) {
        $this.jinit_BasicConstantVelocityMovement_2($basicDecimal, $velocityProperties_l)
        $this.initFields_DelayedConstantVelocityMovement()
        return $this
    }
    [void] init_3($speedBasicDecimal_l, $angle, $otherAngle) {
    }
    [void] process_1($layer) {
        if ($this.timeDelayHelper.isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime)) {
            ([BasicConstantVelocityMovement]$this).process_1($layer)
        }
    }
}


