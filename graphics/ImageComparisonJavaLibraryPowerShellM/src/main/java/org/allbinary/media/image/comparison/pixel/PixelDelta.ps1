# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.pixel

class PixelDelta : JObject {
    static [string] $jinterfaces = ' CacheableInterface '
    [object] $point = $null
    [object] $colorDelta = $null
    [object] $key = $null

    [void] initFields_PixelDelta() {
    }
    [object] jinit_PixelDelta_2($point_l, $colorDelta_l) {
        $this.jinit_JObject_0()
        $this.initFields_PixelDelta()
        $this.setPoint_1($point_l)
        $this.setColorDelta_1($colorDelta_l)
        $this.key = [PixelDelta]::getKey_2($this.getPoint_0(), $this.getColorDelta_0())
        return $this
    }
    [object] getKey_0() {
        return $this.key
        return $null
    }
    static [object] getKey_2($point_l, $colorDelta_l) {
        return [StringMaker]::new().jinit_StringMaker_0().appendint_1([TsUtil]::getInstance_0().hashCode_1($point_l)).append_1([CommonSeps]::getInstance_0().UNDERSCORE).append_1($colorDelta_l.getKey_0().toString_0()).toString_0()
        return $null
    }
    [object] getPoint_0() {
        return $this.point
        return $null
    }
    [void] setPoint_1($point_l) {
        $this.point = $point_l
    }
    [object] getColorDelta_0() {
        return $this.colorDelta
        return $null
    }
    [void] setColorDelta_1($colorDelta_l) {
        $this.colorDelta = $colorDelta_l
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1('PixelDelta: Point: ').append_1($this.point.toString_0()).append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.colorDelta.toString_0()).toString_0()
        return $null
    }
}


