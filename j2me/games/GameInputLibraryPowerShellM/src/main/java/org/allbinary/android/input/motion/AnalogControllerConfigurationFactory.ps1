# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class AnalogControllerConfigurationFactory : JObject {
    [object] $SCALE_FACTOR = 0
    [object] $SCALE_VALUE = 0
    [object] $available = $false
    [object] $analogControllerConfigurationEvent = $null
    static [object] $instance = $null

    static AnalogControllerConfigurationFactory() {
        [AnalogControllerConfigurationFactory]::instance = [AnalogControllerConfigurationFactory]::new().jinit_AnalogControllerConfigurationFactory_0()
    }

    [void] initFields_AnalogControllerConfigurationFactory() {
        $this.SCALE_FACTOR = [ScaleFactorFactory]::getInstance_0().DEFAULT_SCALE_FACTOR
        $this.SCALE_VALUE = [ScaleFactorFactory]::getInstance_0().DEFAULT_SCALE_VALUE
        $this.analogControllerConfigurationEvent = [AnalogControllerConfigurationEvent]::new().jinit_AnalogControllerConfigurationEvent_1($this)
    }
    static [object] getInstance_0() {
        return [AnalogControllerConfigurationFactory]::instance
        return $null
    }
    [object] jinit_AnalogControllerConfigurationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AnalogControllerConfigurationFactory()
        return $this
    }
    [object] isAvailable_0() {
        return $this.available
        return $null
    }
    [void] setAvailable_1($available_l) {
        $this.available = $available_l
        [AnalogControllerConfigurationEventHandler]::getInstance_0().fireEvent_1($this.analogControllerConfigurationEvent)
    }
}


