# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class BasicColorUtil : JObject {
    [object] $ZERO_ARRAY = $null
    [object] $ALPHA = 0
    [object] $isAlpha = $false
    [object] $ffOpaque = $false
    static [object] $instance = $null

    static BasicColorUtil() {
        [BasicColorUtil]::instance = [BasicColorUtil]::new().jinit_BasicColorUtil_0()
    }

    [void] initFields_BasicColorUtil() {
        $this.ZERO_ARRAY = [object[]]::new(0)
        $this.ALPHA = 0xFF000000
        $this.isAlpha = $true
        $this.ffOpaque = $true
    }

    [object] jinit_BasicColorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicColorUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicColorUtil]::instance
        return $null
    }
    [object] getRGB_3($red, $green, $blue) {
        $value = 0
        if ($this.isAlpha) {
            if ($this.ffOpaque) {
                $value = $this.ALPHA
            }
        }
        $value = ((([int]$red -shl 16)) -bor $value)
        $value = ((([int]$green -shl 8)) -bor $value)
        $value = ($blue -bor $value)
        return $value
        return $null
    }
    [object] getARGB_4($alphaValue, $r, $g, $b) {
        return [JR]::i32([JR]::i32([JR]::i32((((([int]$alphaValue -shl 24)) -band $this.ALPHA)) + (((([int]$r -shl 16)) -band 0x00FF0000))) + (((([int]$g -shl 8)) -band 0x0000FF00))) + (($b -band 0x000000FF)))
        return $null
    }
    [object] get_2($alphaValue, $color) {
        return [JR]::i32((((([int]$alphaValue -shl 24)) -band $this.ALPHA)) + $color)
        return $null
    }
    [object] invert_1($color) {
        return (([JR]::i32(0xFFFFFF - $color)) -bor $this.ALPHA)
        return $null
    }
}


