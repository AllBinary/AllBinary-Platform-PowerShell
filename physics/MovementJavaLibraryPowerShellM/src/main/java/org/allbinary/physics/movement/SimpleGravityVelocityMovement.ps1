# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class SimpleGravityVelocityMovement : BasicConstantVelocityMovement {
    [object] $gravityUtil = $null

    [void] initFields_SimpleGravityVelocityMovement() {
        $this.gravityUtil = [GravityUtil]::getInstance_0()
    }
    [object] jinit_SimpleGravityVelocityMovement_1($speedBasicDecimal_l) {
        $this.jinit_BasicConstantVelocityMovement_2($speedBasicDecimal_l, [VelocityProperties]::new().jinit_VelocityProperties_2([JR]::i32($speedBasicDecimal_l.getUnscaled_0()), [JR]::i32($speedBasicDecimal_l.getUnscaled_0())))
        $this.initFields_SimpleGravityVelocityMovement()
        return $this
    }
    [void] process_1($layer) {
        $this.gravityUtil.process_2($this.getVelocityProperties_0(), $this.gravityUtil.GAME_GRAVITY_VELOCITY)
        ([BasicConstantVelocityMovement]$this).process_1($layer)
    }
}


