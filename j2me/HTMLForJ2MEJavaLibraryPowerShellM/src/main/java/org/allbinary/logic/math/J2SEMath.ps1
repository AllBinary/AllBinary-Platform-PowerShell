# Generated Code Do Not Modify
# package org.allbinary.logic.math

class J2SEMath : JObject {
    static [object] $instance = $null

    static J2SEMath() {
        [J2SEMath]::instance = [J2SEMath]::new().jinit_J2SEMath_0()
    }

    [void] initFields_J2SEMath() {
    }

    [object] jinit_J2SEMath_0() {
        $this.jinit_JObject_0()
        $this.initFields_J2SEMath()
        return $this
    }
    static [object] getInstance_0() {
        return [J2SEMath]::instance
        return $null
    }
    [object] round_1($value) {
        return [JMath]::round_1($value)
        return $null
    }
    [object] abs_1($value) {
        return $(if ((($value -lt 0.0))) { ,((-$value)) } else { ,($value) })
        return $null
    }
    [object] absdouble_1($value) {
        return $(if ((($value -lt 0.0))) { ,((-$value)) } else { ,($value) })
        return $null
    }
}


