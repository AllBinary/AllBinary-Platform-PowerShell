# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AdvancedRTSProperties : JObject {
    [object] $shakeListener = $null
    [object] $vibration = $null
    [object] $duration = 0
    [object] $waypointBehaviorBase = $null

    [void] initFields_AdvancedRTSProperties() {
    }
    static [object] createPropertiesSimulated_0() {
        return [AdvancedRTSProperties]::new().jinit_AdvancedRTSProperties_4([NoShakeAnimationListener]::NO_SHAKE_ANIMATION_LISTENER, [AllBinaryNoVibration]::NO_VIBRATION, 0, [WaypointBehaviorBase]::new().jinit_WaypointBehaviorBase_0())
        return $null
    }
    static [object] createProperties_0() {
        return [AdvancedRTSProperties]::new().jinit_AdvancedRTSProperties_4([ShakeAnimationListenerFactory]::getInstance_0(), [AllBinaryVibration]::getInstance_0(), ([GameConfigurationCentral]::getInstance_0().VIBRATION.getValue_0().intValue_0() * 100), [WaypointBehaviorBase]::new().jinit_WaypointBehaviorBase_0())
        return $null
    }
    [object] jinit_AdvancedRTSProperties_4($shakeListener_l, $vibration_l, $duration_l, $waypointBehaviorBase_l) {
        $this.jinit_JObject_0()
        $this.initFields_AdvancedRTSProperties()
        $this.shakeListener = $shakeListener_l
        $this.vibration = $vibration_l
        $this.duration = $duration_l
        $this.waypointBehaviorBase = $waypointBehaviorBase_l
        return $this
    }
}


