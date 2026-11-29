# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class ColorTemperatureUtil : JObject {
    [object] $basicColorFactory = $null
    static [object] $instance = $null

    static ColorTemperatureUtil() {
        [ColorTemperatureUtil]::instance = [ColorTemperatureUtil]::new().jinit_ColorTemperatureUtil_0()
    }

    [void] initFields_ColorTemperatureUtil() {
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
    }

    [object] jinit_ColorTemperatureUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorTemperatureUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ColorTemperatureUtil]::instance
        return $null
    }
    [object] getBasicColor_1($thirdTemp) {
        $basicColor = $this.basicColorFactory.RED
        if (($thirdTemp -gt 3700)) {
            $basicColor = $this.basicColorFactory.PURPLE
        } elseif (($thirdTemp -gt 3200)) {
            $basicColor = $this.basicColorFactory.BLUE
        } elseif (($thirdTemp -gt 2700)) {
            $basicColor = $this.basicColorFactory.PUCE
        } elseif (($thirdTemp -gt 2200)) {
            $basicColor = $this.basicColorFactory.WHITE
        } elseif (($thirdTemp -gt 1700)) {
            $basicColor = $this.basicColorFactory.GREEN
        } elseif (($thirdTemp -gt 1200)) {
            $basicColor = $this.basicColorFactory.YELLOW
        } elseif (($thirdTemp -gt 700)) {
            $basicColor = $this.basicColorFactory.ORANGE
        }
        return $basicColor
        return $null
    }
}


