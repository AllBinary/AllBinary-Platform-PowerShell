# Generated Code Do Not Modify
# package org.allbinary.game.layer

class VehicleProperties : JObject {
    [object] $velocityProperties = $null
    [object] $vehicleFrictionProperties = $null

    [void] initFields_VehicleProperties() {
    }
    [object] jinit_VehicleProperties_2($velocityProperties_l, $vehicleFrictionProperties_l) {
        $this.jinit_JObject_0()
        $this.initFields_VehicleProperties()
        $this.velocityProperties = $velocityProperties_l
        $this.vehicleFrictionProperties = $vehicleFrictionProperties_l
        return $this
    }
    [object] getVehicleFrictionProperties_0() {
        return $this.vehicleFrictionProperties
        return $null
    }
    [void] setVehicleFrictionProperties_1($vehicleFrictionProperties_l) {
        $this.vehicleFrictionProperties = $vehicleFrictionProperties_l
    }
    [object] getVelocityProperties_0() {
        return $this.velocityProperties
        return $null
    }
}


