# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class AccelerometerSensorUpdateProcessor : Processor {

    [void] initFields_AccelerometerSensorUpdateProcessor() {
    }

    [object] jinit_AccelerometerSensorUpdateProcessor_0() {
        $this.jinit_Processor_0()
        $this.initFields_AccelerometerSensorUpdateProcessor()
        return $this
    }
    [void] process_0() {
        $sensorFeatureFactory = [SensorFeatureFactory]::getInstance_0()
        if ([Features]::getInstance_0().isFeature_1($sensorFeatureFactory.ORIENTATION_SENSORS)) {
            [AccelerometerSensorFactory]::getInstance_0().setCompleteMotionGestureInputEventListener_1([SingleKeyPressGameKeyFromMotionGestureEventListener]::new().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0())
        } elseif ([Features]::getInstance_0().isFeature_1($sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)) {
            [AccelerometerSensorFactory]::getInstance_0().setCompleteMotionGestureInputEventListener_1([SingleKeyPressGameKeyFromMotionGestureEventListener]::new().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0())
        } elseif ([Features]::getInstance_0().isFeature_1($sensorFeatureFactory.NO_ORIENTATION)) {
            [AccelerometerSensorFactory]::getInstance_0().setCompleteMotionGestureInputEventListener_1([NoCompleteMotionGestureInputEventListener]::getInstance_0())
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Sensor Feature Not Set'))
        }
    }
}


