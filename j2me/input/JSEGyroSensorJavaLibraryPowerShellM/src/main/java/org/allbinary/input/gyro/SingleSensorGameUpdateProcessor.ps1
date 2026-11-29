# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class SingleSensorGameUpdateProcessor : SensorGameUpdateProcessor {
    [object] $accelerometerSensorUpdateProcessor = $null
    [object] $gyroSensorUpdateProcessor = $null

    [void] initFields_SingleSensorGameUpdateProcessor() {
        $this.accelerometerSensorUpdateProcessor = [AccelerometerSensorUpdateProcessor]::new().jinit_AccelerometerSensorUpdateProcessor_0()
        $this.gyroSensorUpdateProcessor = [GyroSensorUpdateProcessor]::new().jinit_GyroSensorUpdateProcessor_0()
    }

    [object] jinit_SingleSensorGameUpdateProcessor_0() {
        $this.jinit_SensorGameUpdateProcessor_0()
        $this.initFields_SingleSensorGameUpdateProcessor()
        return $this
    }
    [void] process_1($anyType) {
        $this.setNoSensors_0()
    }
    [void] sendNotifications_1($anyType) {
    }
}


