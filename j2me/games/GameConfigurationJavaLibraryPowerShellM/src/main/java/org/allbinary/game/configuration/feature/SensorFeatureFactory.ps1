# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class SensorFeatureFactory : JObject {
    [object] $NO_ORIENTATION = $null
    [object] $ORIENTATION_SENSORS = $null
    [object] $SIMULATED_ORIENTATION_SENSORS = $null
    [object] $YAW = $null
    [object] $YAW_MINUS_RIGHT_PLUS_LEFT = $null
    [object] $YAW_MINUS_LEFT_PLUS_RIGHT = $null
    [object] $PITCH = $null
    [object] $ROLL = $null
    static [object] $instance = $null

    static SensorFeatureFactory() {
        [SensorFeatureFactory]::instance = [SensorFeatureFactory]::new().jinit_SensorFeatureFactory_0()
    }

    [void] initFields_SensorFeatureFactory() {
        $this.NO_ORIENTATION = [SensorFeature]::new().jinit_SensorFeature_1('No Orientation')
        $this.ORIENTATION_SENSORS = [SensorFeature]::new().jinit_SensorFeature_1('Orientation Sensors')
        $this.SIMULATED_ORIENTATION_SENSORS = [SensorFeature]::new().jinit_SensorFeature_1('Simulated Orientation Sensors')
        $this.YAW = [SensorFeature]::new().jinit_SensorFeature_1('Yaw')
        $this.YAW_MINUS_RIGHT_PLUS_LEFT = [SensorFeature]::new().jinit_SensorFeature_1('Yaw -Right +Left')
        $this.YAW_MINUS_LEFT_PLUS_RIGHT = [SensorFeature]::new().jinit_SensorFeature_1('Yaw -Left +Right ')
        $this.PITCH = [SensorFeature]::new().jinit_SensorFeature_1('Pitch')
        $this.ROLL = [SensorFeature]::new().jinit_SensorFeature_1('Roll')
    }
    static [object] getInstance_0() {
        return [SensorFeatureFactory]::instance
        return $null
    }
    [object] jinit_SensorFeatureFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SensorFeatureFactory()
        return $this
    }
}


