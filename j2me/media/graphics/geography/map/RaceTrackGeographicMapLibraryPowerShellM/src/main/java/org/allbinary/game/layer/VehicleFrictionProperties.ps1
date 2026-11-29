# Generated Code Do Not Modify
# package org.allbinary.game.layer

class VehicleFrictionProperties : FrictionProperties {
    [object] $TIRE_FRICTION_NOMINATOR = 0
    [object] $BRAKE_FRICTION_NOMINATOR = 0
    [object] $AIR_FRICTION_NOMINATOR = 0
    [object] $CRASH_FRICTION_NOMINATOR = 0

    [void] initFields_VehicleFrictionProperties() {
    }
    [object] jinit_VehicleFrictionProperties_4($tireFriction, $brakeFriction, $airFriction, $crashFriction) {
        $this.jinit_FrictionProperties_0()
        $this.initFields_VehicleFrictionProperties()
        $this.TIRE_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $tireFriction)
        $this.BRAKE_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $brakeFriction)
        $this.AIR_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $airFriction)
        $this.CRASH_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $crashFriction)
        return $this
    }
    [object] getTireFrictionNominator_0() {
        return $this.TIRE_FRICTION_NOMINATOR
        return $null
    }
    [object] getBrakeFrictionNominator_0() {
        return $this.BRAKE_FRICTION_NOMINATOR
        return $null
    }
    [object] getAirFrictionNominator_0() {
        return $this.AIR_FRICTION_NOMINATOR
        return $null
    }
    [object] getCrashFrictionNominator_0() {
        return $this.CRASH_FRICTION_NOMINATOR
        return $null
    }
}


