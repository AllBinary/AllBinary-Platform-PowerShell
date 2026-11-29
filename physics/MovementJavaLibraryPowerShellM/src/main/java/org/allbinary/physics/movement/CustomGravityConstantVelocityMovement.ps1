# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class CustomGravityConstantVelocityMovement : BasicConstantVelocityMovement {
    [object] $customGravity = 0
    [object] $gravityUtil = $null

    [void] initFields_CustomGravityConstantVelocityMovement() {
        $this.gravityUtil = [GravityUtil]::getInstance_0()
    }
    [object] jinit_CustomGravityConstantVelocityMovement_2($speedBasicDecimal_l, $customGravity_l) {
        $this.jinit_BasicConstantVelocityMovement_2($speedBasicDecimal_l, [VelocityProperties]::new().jinit_VelocityProperties_2([JR]::i32($speedBasicDecimal_l.getUnscaled_0()), [JR]::i32($speedBasicDecimal_l.getUnscaled_0())))
        $this.initFields_CustomGravityConstantVelocityMovement()
        $this.customGravity = $customGravity_l
        return $this
    }
    [void] process_1($layer) {
        ([BasicConstantVelocityMovement]$this).process_1($layer)
        $this.gravityUtil.process_2($this.getVelocityProperties_0(), $this.customGravity)
        $velocityProperties_l = $this.getVelocityProperties_0()
        $velocityProperties_l.limitMaxYForwardVelocity_0()
    }
}


