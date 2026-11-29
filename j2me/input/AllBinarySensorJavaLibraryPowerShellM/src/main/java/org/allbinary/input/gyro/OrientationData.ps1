# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class OrientationData : JObject {
    [object] $ORIENTATION_SENSOR_INPUT = $null
    [object] $ORIENTATION_TYPE = $null
    static [object] $SINGLETON = $null

    static OrientationData() {
        [OrientationData]::SINGLETON = [OrientationData]::new().jinit_OrientationData_0()
    }

    [void] initFields_OrientationData() {
        $this.ORIENTATION_SENSOR_INPUT = 'Orientation Sensor Input'
        $this.ORIENTATION_TYPE = 'Orientation Type'
    }
    [object] jinit_OrientationData_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrientationData()
        return $this
    }
    static [object] getInstance_0() {
        return [OrientationData]::SINGLETON
        return $null
    }
}


