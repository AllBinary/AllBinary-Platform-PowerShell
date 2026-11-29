# Generated Code Do Not Modify
# package org.allbinary.input.accelerometer

class AccelerometerSensorFactory : JObject {
    static [object] $allBinaryAccelerometerSensor = $null

    static AccelerometerSensorFactory() {
        [AccelerometerSensorFactory]::allBinaryAccelerometerSensor = [AllBinaryOrientationSensor]::NULL_ALLBINARY_ORIENTATION_SENSOR
    }

    [void] initFields_AccelerometerSensorFactory() {
    }

    [object] jinit_AccelerometerSensorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AccelerometerSensorFactory()
        return $this
    }
    static [void] init_0() {
        $features = [Features]::getInstance_0()
        $sensorFeatureFactory = [SensorFeatureFactory]::getInstance_0()
        if ($features.isFeature_1($sensorFeatureFactory.ORIENTATION_SENSORS)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Orientation Sensors'))
        } elseif ($features.isFeature_1($sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Simulation Sensors'))
        } elseif ($features.isFeature_1($sensorFeatureFactory.NO_ORIENTATION)) {
            [AccelerometerSensorFactory]::allBinaryAccelerometerSensor = [NoAccelerometerSensor]::new().jinit_NoAccelerometerSensor_0()
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Such SensorFeature'))
        }
    }
    static [object] getInstance_0() {
        return [AccelerometerSensorFactory]::allBinaryAccelerometerSensor
        return $null
    }
}


