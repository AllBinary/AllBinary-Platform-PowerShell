# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class ABStringComponent : JObject {
    static [object] $NULL_STRING_COMPONENT = $null

    static ABStringComponent() {
        [ABStringComponent]::NULL_STRING_COMPONENT = [ABStringComponent]::new().jinit_ABStringComponent_2([BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE)
    }

    [void] initFields_ABStringComponent() {
    }
    [object] getBackgroundBasicColor_0() {
        return [BasicColorFactory]::getInstance_0().WHITE
        return $null
    }
    [object] jinit_ABStringComponent_2($backgroundBasicColor, $foregroundBasicColor) {
        $this.jinit_JObject_0()
        $this.initFields_ABStringComponent()
        return $this
    }
    [object] getForegroundBasicColor_0() {
        return [BasicColorFactory]::getInstance_0().WHITE
        return $null
    }
    [void] setForegroundBasicColor_1($foregroundBasicColor) {
    }
}


