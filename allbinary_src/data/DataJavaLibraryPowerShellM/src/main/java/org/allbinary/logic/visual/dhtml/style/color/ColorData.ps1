# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.color

class ColorData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static ColorData() {
        [ColorData]::instance = [ColorData]::new().jinit_ColorData_0()
    }

    [void] initFields_ColorData() {
        $this.NAME = 'COLOR_NAME'
    }
    static [object] getInstance_0() {
        return [ColorData]::instance
        return $null
    }
    [object] jinit_ColorData_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorData()
        return $this
    }
}


