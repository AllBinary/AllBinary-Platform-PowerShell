# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class GyroSensorFactory : JObject {
    static [object] $allBinaryGyroSensor = $null

    [void] initFields_GyroSensorFactory() {
    }

    [object] jinit_GyroSensorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GyroSensorFactory()
        return $this
    }
    static [void] init_0() {
        [GyroSensorFactory]::allBinaryGyroSensor = [NoGyroSensor]::new().jinit_NoGyroSensor_0()
    }
    static [object] getInstance_0() {
        return [GyroSensorFactory]::allBinaryGyroSensor
        return $null
    }
}


