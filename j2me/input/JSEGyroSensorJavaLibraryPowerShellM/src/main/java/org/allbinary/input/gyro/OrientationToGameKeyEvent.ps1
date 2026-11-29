# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class OrientationToGameKeyEvent : JObject {
    [object] $allBinaryGyroSensor = $null
    [object] $MIN = 0

    [void] initFields_OrientationToGameKeyEvent() {
        $this.MIN = 15
    }
    [object] jinit_OrientationToGameKeyEvent_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrientationToGameKeyEvent()
        if ([Features]::getInstance_0().isFeature_1([SensorFeatureFactory]::getInstance_0().NO_ORIENTATION)) {
            $this.allBinaryGyroSensor = [NoGyroSensor]::new().jinit_NoGyroSensor_0()
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not Such Feature'))
        }
        return $this
    }
    [void] setAllBinaryGyroSensor_1($allBinaryGyroSensor_l) {
        $this.allBinaryGyroSensor = $allBinaryGyroSensor_l
    }
    [object] getAllBinaryGyroSensor_0() {
        return $this.allBinaryGyroSensor
        return $null
    }
    [void] process_0() {
    }
    [void] updateGameKeyEvents_4($orientation, $yaw, $pitch, $roll) {
    }
}


