# Generated Code Do Not Modify
# package org.allbinary.input

class AllBinarySensorManager : JObject {
    [object] $ORIENTATION_SENSOR_INPUT = $null
    [object] $ORIENTATION_TYPE = $null
    [object] $list = $null
    static [object] $instance = $null

    static AllBinarySensorManager() {
        [AllBinarySensorManager]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_AllBinarySensorManager() {
        $this.ORIENTATION_SENSOR_INPUT = 'Orientation Sensor Input'
        $this.ORIENTATION_TYPE = 'Orientation Type'
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        if (([JR]::eq([AllBinarySensorManager]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [AllBinarySensorManager]::instance = [AllBinarySensorManager]::new().jinit_AllBinarySensorManager_0()
        }
        return [AllBinarySensorManager]::instance
        return $null
    }
    [object] jinit_AllBinarySensorManager_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinarySensorManager()
        return $this
    }
    [void] init_0() {
    }
    [object] getSensorNamesList_0() {
        return $this.list
        return $null
    }
    [void] shutdown_0() {
    }
}


