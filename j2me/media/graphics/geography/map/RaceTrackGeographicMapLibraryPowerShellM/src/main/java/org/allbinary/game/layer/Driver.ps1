# Generated Code Do Not Modify
# package org.allbinary.game.layer

class Driver : JObject {
    [object] $turnSpeed = $null
    [object] $trackPathSelectionSkill = $null
    [object] $aggression = $null
    static [object] $NULL_DRIVER = $null

    static Driver() {
        [Driver]::NULL_DRIVER = [Driver]::new().jinit_Driver_3([SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0), [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0), [Aggression]::new().jinit_Aggression_3([SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0), [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0), [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)))
    }

    [void] initFields_Driver() {
        $this.turnSpeed = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)
        $this.trackPathSelectionSkill = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(0)
    }
    [object] jinit_Driver_3($turnSpeed_l, $trackPathSelectionSkill_l, $aggression_l) {
        $this.jinit_JObject_0()
        $this.initFields_Driver()
        $this.setTurnSpeed_1($turnSpeed_l)
        $this.setTrackPathSelectionSkill_1($trackPathSelectionSkill_l)
        $this.aggression = $aggression_l
        return $this
    }
    [object] getTurnSpeed_0() {
        return $this.turnSpeed
        return $null
    }
    [void] setTurnSpeed_1($turnSpeed_l) {
        $this.turnSpeed = $turnSpeed_l
    }
    [object] getTrackPathSelectionSkill_0() {
        return $this.trackPathSelectionSkill
        return $null
    }
    [void] setTrackPathSelectionSkill_1($trackPathSelectionSkill_l) {
        $this.trackPathSelectionSkill = $trackPathSelectionSkill_l
    }
    [object] getAggression_0() {
        return $this.aggression
        return $null
    }
    [void] setAggression_1($aggression_l) {
        $this.aggression = $aggression_l
    }
}


