# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class ColorChangeEvent : AllBinaryEventObject {
    [object] $basicColor = $null

    [void] initFields_ColorChangeEvent() {
        $this.basicColor = [BasicColorFactory]::getInstance_0().WHITE
    }
    [object] jinit_ColorChangeEvent_1($anyType) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_ColorChangeEvent()
        return $this
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
}


