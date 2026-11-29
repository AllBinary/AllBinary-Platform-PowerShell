# Generated Code Do Not Modify
# package org.allbinary.input.gyro

class AllBinaryOrientationSensor : AllBinarySensor {
    [object] $listener = $null
    static [object] $NULL_ALLBINARY_ORIENTATION_SENSOR = $null

    static AllBinaryOrientationSensor() {
        [AllBinaryOrientationSensor]::NULL_ALLBINARY_ORIENTATION_SENSOR = [AllBinaryOrientationSensor]::new().jinit_AllBinaryOrientationSensor_0()
    }

    [void] initFields_AllBinaryOrientationSensor() {
        $this.listener = [NoCompleteMotionGestureInputEventListener]::getInstance_0()
    }
    [void] setListener_1($completeMotionGestureInputEventListenerInterface) {
        $this.listener = $completeMotionGestureInputEventListenerInterface
    }
    [object] jinit_AllBinaryOrientationSensor_0() {
        $this.jinit_AllBinarySensor_0()
        $this.initFields_AllBinaryOrientationSensor()
        return $this
    }
    [object] getOrientation_0() {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
}


