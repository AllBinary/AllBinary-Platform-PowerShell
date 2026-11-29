# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class BasicGravityConstantVelocityMovement : BasicConstantVelocityMovement {
    [object] $gravityUtil = $null

    [void] initFields_BasicGravityConstantVelocityMovement() {
        $this.gravityUtil = [GravityUtil]::getInstance_0()
    }
    [object] jinit_BasicGravityConstantVelocityMovement_1($speedBasicDecimal_l) {
        $this.jinit_BasicConstantVelocityMovement_2($speedBasicDecimal_l, [VelocityProperties]::new().jinit_VelocityProperties_2([JR]::i32($speedBasicDecimal_l.getUnscaled_0()), [JR]::i32($speedBasicDecimal_l.getUnscaled_0())))
        $this.initFields_BasicGravityConstantVelocityMovement()
        return $this
    }
    [void] process_1($layer) {
        ([BasicConstantVelocityMovement]$this).process_1($layer)
        $this.gravityUtil.process_2($this.getVelocityProperties_0(), $this.gravityUtil.GAME_GRAVITY_VELOCITY)
    }
}


