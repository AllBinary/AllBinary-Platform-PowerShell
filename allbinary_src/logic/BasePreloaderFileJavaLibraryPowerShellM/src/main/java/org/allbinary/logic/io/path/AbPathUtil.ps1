# Generated Code Do Not Modify
# package org.allbinary.logic.io.path

class AbPathUtil : JObject {
    [object] $NO_ABPATH = $null
    static [object] $instance = $null

    static AbPathUtil() {
        [AbPathUtil]::instance = [AbPathUtil]::new().jinit_AbPathUtil_0()
    }

    [void] initFields_AbPathUtil() {
        $this.NO_ABPATH = [AbPath]::createAbPath_0()
    }

    [object] jinit_AbPathUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbPathUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AbPathUtil]::instance
        return $null
    }
}


