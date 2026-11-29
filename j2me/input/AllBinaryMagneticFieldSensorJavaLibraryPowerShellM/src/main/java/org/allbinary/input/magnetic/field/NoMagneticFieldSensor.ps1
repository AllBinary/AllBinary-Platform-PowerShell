# Generated Code Do Not Modify
# package org.allbinary.input.magnetic.field

class NoMagneticFieldSensor : AllBinaryMagneticFieldSensor {
    static [string] $jinterfaces = ' AllBinarySensorListener '

    [void] initFields_NoMagneticFieldSensor() {
    }

    [object] jinit_NoMagneticFieldSensor_0() {
        $this.jinit_AllBinaryMagneticFieldSensor_0()
        $this.initFields_NoMagneticFieldSensor()
        return $this
    }
    [object] getOrientation_0() {
        return [Orientation]::NONE
        return $null
    }
    [void] onSensorChange_0() {
    }
}


