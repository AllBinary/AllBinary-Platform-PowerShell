# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class NoGyroSensor : AllBinaryOrientationSensor {
    static [string] $jinterfaces = ' AllBinarySensorListener '

    [void] initFields_NoGyroSensor() {
    }
    [object] jinit_NoGyroSensor_0() {
        $this.jinit_AllBinaryOrientationSensor_0()
        $this.initFields_NoGyroSensor()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [object] getOrientation_0() {
        return [Orientation]::NONE
        return $null
    }
    [void] onSensorChange_0() {
    }
}


