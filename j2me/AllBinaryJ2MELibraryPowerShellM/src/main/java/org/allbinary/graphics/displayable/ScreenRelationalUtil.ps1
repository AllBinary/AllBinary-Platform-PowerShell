# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable

class ScreenRelationalUtil : JObject {
    static [object] $instance = $null

    static ScreenRelationalUtil() {
        [ScreenRelationalUtil]::instance = [ScreenRelationalUtil]::new().jinit_ScreenRelationalUtil_0()
    }

    [void] initFields_ScreenRelationalUtil() {
    }

    [object] jinit_ScreenRelationalUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ScreenRelationalUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ScreenRelationalUtil]::instance
        return $null
    }
    [object] getScaleImage_1($image) {
        return $this.getScaleWH_2($image.getWidth_0(), $image.getHeight_0())
        return $null
    }
    [object] getScaleWH_2($aWidth, $aHeight) {
        return $this.getScaleWHA_3($aWidth, $aHeight, 20)
        return $null
    }
    [object] getScaleWHA_3($aWidth, $aHeight, $add) {
        $displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $last = $displayInfoSingleton.getLast_0()
        $width = [JR]::f32($last[$displayInfoSingleton.WIDTH])
        $height = [JR]::f32($last[$displayInfoSingleton.HEIGHT])
        $largestSize = $width
        if (($largestSize -lt $height)) {
            $largestSize = $height
        }
        $scale = [JR]::f32(($largestSize) / [JR]::f32($aWidth))
        return $scale
        return $null
    }
    [object] getScaledHeight_2($aWidth, $aHeight) {
        return [JR]::d2i(([JR]::f32($this.getScaleWH_2($aWidth, $aHeight) * [JR]::f32($aHeight))))
        return $null
    }
    [object] getScaledHeightAdd_3($aWidth, $aHeight, $add) {
        return [JR]::d2i(([JR]::f32($this.getScaleWHA_3($aWidth, $aHeight, $add) * [JR]::f32($aHeight))))
        return $null
    }
}


