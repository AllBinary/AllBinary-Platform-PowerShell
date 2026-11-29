# Generated Code Do Not Modify
# package org.allbinary.media

class ScaleProperties : JObject {
    [object] $scaleX = 0.0
    [object] $scaleY = 0.0
    [object] $scaleWidth = 0
    [object] $scaleHeight = 0
    [object] $shouldScale = $false
    static [object] $instance = $null

    static ScaleProperties() {
        [ScaleProperties]::instance = [ScaleProperties]::new().jinit_ScaleProperties_0()
    }

    [void] initFields_ScaleProperties() {
        $this.scaleX = [JR]::f32(1.0)
        $this.scaleY = [JR]::f32(1.0)
    }

    [object] jinit_ScaleProperties_0() {
        $this.jinit_JObject_0()
        $this.initFields_ScaleProperties()
        return $this
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().COLON_SEP).appendboolean_1($this.shouldScale).append_1('scaleX: ').appendfloat_1($this.scaleX).append_1('scaleY: ').appendfloat_1($this.scaleY).append_1('scaleWidth: ').appendint_1($this.scaleWidth).append_1('scaleHeight: ').appendint_1($this.scaleHeight).toString_0()
        return $null
    }
}


