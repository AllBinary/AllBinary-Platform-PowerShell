# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class SensorGameUpdateProcessor : JObject {
    [object] $inputSensor = $null

    [void] initFields_SensorGameUpdateProcessor() {
    }

    [object] jinit_SensorGameUpdateProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_SensorGameUpdateProcessor()
        return $this
    }
    [void] setInputSensor_1($inputSensor_l) {
        $this.inputSensor = $inputSensor_l
    }
    [object] getInputSensor_0() {
        return $this.inputSensor
        return $null
    }
    [void] process_1($anyType) {
    }
    [void] sendNotifications_1($anyType) {
    }
    [object] isAnySensor_0() {
        if (([JR]::eq($this.inputSensor, [NoAllBinarySensor]::getInstance_0()))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [void] setNoSensors_0() {
        [GyroSensorFactory]::getInstance_0().setCompleteMotionGestureInputEventListener_1([NoCompleteMotionGestureInputEventListener]::getInstance_0())
        [AccelerometerSensorFactory]::getInstance_0().setCompleteMotionGestureInputEventListener_1([NoCompleteMotionGestureInputEventListener]::getInstance_0())
        $this.setInputSensor_1([NoAllBinarySensor]::getInstance_0())
    }
}


