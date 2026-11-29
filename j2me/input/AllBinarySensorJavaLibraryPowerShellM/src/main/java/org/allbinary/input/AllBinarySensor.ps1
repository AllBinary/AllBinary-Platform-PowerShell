# Generated Code Do Not Modify
# package org.allbinary.input

class AllBinarySensor : JObject {
    static [string] $jinterfaces = ' AllBinarySensorListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $NULL_ALLBINARY_SENSOR = $null
    static [object] $max = 100

    static AllBinarySensor() {
        [AllBinarySensor]::NULL_ALLBINARY_SENSOR = [AllBinarySensor]::new().jinit_AllBinarySensor_0()
    }

    [void] initFields_AllBinarySensor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AllBinarySensor_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinarySensor()
        return $this
    }
    [void] init_0() {
    }
    [void] update_0() {
    }
    static [void] setMax_1($max_l) {
        [AllBinarySensor]::max = $max_l
    }
    static [object] getMax_0() {
        return [AllBinarySensor]::max
        return $null
    }
    [object] getId_0() {
        return [AllBinarySensor]::getMax_0()
        return $null
    }
    [void] shutdown_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'shutdown')
    }
    [void] onSensorChange_0() {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, $this)
    }
}


