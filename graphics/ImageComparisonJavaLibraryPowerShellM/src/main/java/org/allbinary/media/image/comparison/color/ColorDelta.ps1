# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.color

class ColorDelta : JObject {
    static [string] $jinterfaces = ' CacheableInterface '
    [object] $rgb1 = 0
    [object] $rgb2 = 0
    [object] $key = $null

    [void] initFields_ColorDelta() {
    }
    [object] jinit_ColorDelta_2($rgb1_l, $rgb2_l) {
        $this.jinit_JObject_0()
        $this.initFields_ColorDelta()
        $this.setRgb1_1($rgb1_l)
        $this.setRgb2_1($rgb2_l)
        $this.key = [ColorDelta]::getKey_2($rgb1_l, $rgb2_l)
        return $this
    }
    [object] getKey_0() {
        return $this.key
        return $null
    }
    static [object] getKey_2($rgb1_l, $rgb2_l) {
        return [StringMaker]::new().jinit_StringMaker_0().append_1([JInteger]::toString_1($rgb1_l)).append_1([CommonSeps]::getInstance_0().UNDERSCORE).append_1([JInteger]::toString_1($rgb2_l)).toString_0()
        return $null
    }
    [object] getRgb1_0() {
        return $this.rgb1
        return $null
    }
    [void] setRgb1_1($rgb1_l) {
        $this.rgb1 = $rgb1_l
    }
    [object] getRgb2_0() {
        return $this.rgb2
        return $null
    }
    [void] setRgb2_1($rgb2_l) {
        $this.rgb2 = $rgb2_l
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1('ColorDelta: ').append_1([StringUtil]::getInstance_0().toString_1($this.getKey_0())).append_1(' RGB1: ').appendint_1($this.getRgb1_0()).append_1(' RGB2: ').appendint_1($this.getRgb2_0()).toString_0()
        return $null
    }
}


