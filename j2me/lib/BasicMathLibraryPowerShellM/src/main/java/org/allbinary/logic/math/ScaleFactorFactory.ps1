# Generated Code Do Not Modify
# package org.allbinary.logic.math

class ScaleFactorFactory : JObject {
    [object] $DEFAULT_SCALE_FACTOR = 0
    [object] $DEFAULT_SCALE_VALUE = 0
    static [object] $instance = $null

    static ScaleFactorFactory() {
        [ScaleFactorFactory]::instance = [ScaleFactorFactory]::new().jinit_ScaleFactorFactory_0()
    }

    [void] initFields_ScaleFactorFactory() {
        $this.DEFAULT_SCALE_FACTOR = 10
        $this.DEFAULT_SCALE_VALUE = 1024
    }

    [object] jinit_ScaleFactorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ScaleFactorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ScaleFactorFactory]::instance
        return $null
    }
}


