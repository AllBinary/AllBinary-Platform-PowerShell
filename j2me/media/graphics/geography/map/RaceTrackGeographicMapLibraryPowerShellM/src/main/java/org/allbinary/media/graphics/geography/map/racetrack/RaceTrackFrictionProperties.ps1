# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class RaceTrackFrictionProperties : JObject {
    [object] $ROAD_FRICTION_NOMINATOR = 0
    [object] $GROUND_FRICTION_NOMINATOR = 0

    [void] initFields_RaceTrackFrictionProperties() {
    }
    [object] jinit_RaceTrackFrictionProperties_2($roadFriction, $groundFriction) {
        $this.jinit_JObject_0()
        $this.initFields_RaceTrackFrictionProperties()
        $this.ROAD_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $roadFriction)
        $this.GROUND_FRICTION_NOMINATOR = [JR]::i32([FrictionData]::getFrictionDenominator_0() - $groundFriction)
        return $this
    }
    [object] getRoadFrictionNominator_0() {
        return $this.ROAD_FRICTION_NOMINATOR
        return $null
    }
    [object] getGroundFrictionNominator_0() {
        return $this.GROUND_FRICTION_NOMINATOR
        return $null
    }
}


