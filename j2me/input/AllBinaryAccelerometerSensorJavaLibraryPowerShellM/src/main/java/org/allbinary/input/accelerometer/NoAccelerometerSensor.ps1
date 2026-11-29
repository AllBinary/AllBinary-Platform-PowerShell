# Generated Code Do Not Modify
# package org.allbinary.input.accelerometer

class NoAccelerometerSensor : AllBinaryOrientationSensor {

    [void] initFields_NoAccelerometerSensor() {
    }
    [object] jinit_NoAccelerometerSensor_0() {
        $this.jinit_AllBinaryOrientationSensor_0()
        $this.initFields_NoAccelerometerSensor()
        return $this
    }
    [object] getOrientation_0() {
        return [Orientation]::NONE
        return $null
    }
    [void] onSensorChange_0() {
    }
}


