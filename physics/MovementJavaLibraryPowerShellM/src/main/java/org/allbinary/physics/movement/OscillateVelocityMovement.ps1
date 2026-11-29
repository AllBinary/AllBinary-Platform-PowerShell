# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class OscillateVelocityMovement : BasicConstantVelocityMovement {
    [object] $oscillateMin = 0
    [object] $oscillateMax = 0
    [object] $oscillate = 0
    [object] $oscillatePositive = $false

    [void] initFields_OscillateVelocityMovement() {
    }
    [object] jinit_OscillateVelocityMovement_3($speedBasicDecimal_l, $oscillateMin_l, $oscillateMax_l) {
        $this.jinit_BasicConstantVelocityMovement_2($speedBasicDecimal_l, [VelocityProperties]::new().jinit_VelocityProperties_2([JR]::i32($speedBasicDecimal_l.getUnscaled_0()), [JR]::i32($speedBasicDecimal_l.getUnscaled_0())))
        $this.initFields_OscillateVelocityMovement()
        $this.oscillateMin = $oscillateMin_l
        $this.oscillateMax = $oscillateMax_l
        return $this
    }
    [void] process_1($layer) {
        ([BasicConstantVelocityMovement]$this).process_1($layer)
        if (($this.oscillate -lt $this.oscillateMin)) {
            $this.oscillatePositive = $true
        } elseif (($this.oscillate -gt $this.oscillateMax)) {
            $this.oscillatePositive = $false
        }
        if ($this.oscillatePositive) {
            $this.oscillate++
            $this.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addint_1(2000)
        } else {
            $this.oscillate--
            $this.getVelocityProperties_0().getVelocityXBasicDecimalP_0().subtractint_1(2000)
        }
    }
}


