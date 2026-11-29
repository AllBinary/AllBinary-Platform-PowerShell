# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class BasicColorSetUtil : JObject {
    static [object] $instance = $null

    static BasicColorSetUtil() {
        [BasicColorSetUtil]::instance = [BasicColorSetUtil]::new().jinit_BasicColorSetUtil_0()
    }

    [void] initFields_BasicColorSetUtil() {
    }
    static [object] getInstance_0() {
        return [BasicColorSetUtil]::instance
        return $null
    }
    [object] jinit_BasicColorSetUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicColorSetUtil()
        return $this
    }
    [void] setBasicColorP_2($graphics, $basicColor) {
        $graphics.setColor_1($basicColor.intValue_0())
    }
    [void] setBasicColorP3_3($graphics, $basicColor, $value) {
        $graphics.setColor_1($value)
    }
}


