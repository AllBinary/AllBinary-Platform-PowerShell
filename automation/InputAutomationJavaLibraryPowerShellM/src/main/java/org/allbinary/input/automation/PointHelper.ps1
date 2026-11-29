# Generated Code Do Not Modify
# package org.allbinary.input.automation

class PointHelper : JObject {
    static [object] $two = 2

    [void] initFields_PointHelper() {
    }
    [object] jinit_PointHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_PointHelper()
        return $this
    }
    static [object] getCenterPoint_1($rectangle) {
        $x = ([double]($rectangle.getX_0()) + ([double]($rectangle.getWidth_0()) / [PointHelper]::two))
        $y = ([double]($rectangle.getY_0()) + ([double]($rectangle.getHeight_0()) / [PointHelper]::two))
        return [PointFactory]::getInstance_2([JR]::d2i($x), [JR]::d2i($y))
        return $null
    }
}


