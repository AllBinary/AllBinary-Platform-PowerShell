# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class ColorUtil : JObject {
    static [object] $instance = $null

    static ColorUtil() {
        [ColorUtil]::instance = [ColorUtil]::new().jinit_ColorUtil_0()
    }

    [void] initFields_ColorUtil() {
    }

    [object] jinit_ColorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ColorUtil]::instance
        return $null
    }
    [object] isGreyishOrWhiteLike_1($color) {
        if (((([JMath]::abs_1([JR]::i32($color.getRed_0() - $color.getGreen_0())) -gt 20) -or ([JMath]::abs_1([JR]::i32($color.getRed_0() - $color.getBlue_0())) -gt 20)) -or ([JMath]::abs_1([JR]::i32($color.getGreen_0() - $color.getBlue_0())) -gt 20))) {
            return $false
        }
        return $true
        return $null
    }
    [object] isDark_1($color) {
        if (((($color.getRed_0() -lt 0x77) -and ($color.getRed_0() -lt 0x77)) -and ($color.getRed_0() -lt 0x77))) {
            return $true
        }
        return $false
        return $null
    }
}


