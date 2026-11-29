# Generated Code Do Not Modify
# package org.allbinary.input

class NoAllBinarySensor : AllBinarySensor {
    static [object] $instance = $null

    static NoAllBinarySensor() {
        [NoAllBinarySensor]::instance = [NoAllBinarySensor]::new().jinit_NoAllBinarySensor_0()
    }

    [void] initFields_NoAllBinarySensor() {
    }
    static [object] getInstance_0() {
        return [NoAllBinarySensor]::instance
        return $null
    }
    [object] jinit_NoAllBinarySensor_0() {
        $this.jinit_AllBinarySensor_0()
        $this.initFields_NoAllBinarySensor()
        return $this
    }
}


