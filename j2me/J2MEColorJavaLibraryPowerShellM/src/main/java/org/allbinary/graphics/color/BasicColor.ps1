# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class BasicColor : JObject {
    [object] $name = $null
    [object] $value = 0
    [object] $redComponent = 0.0
    [object] $greenComponent = 0.0
    [object] $blueComponent = 0.0
    [object] $alphaComponent = 0.0
    [object] $red = 0
    [object] $green = 0
    [object] $blue = 0
    [object] $alpha = 0

    [void] initFields_BasicColor() {
    }
    [object] jinit_BasicColor_3($alphaValue, $value_l, $name_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicColor()
        $this.name = $name_l
        $tempValue = 0
        $basicColorUtil = [BasicColorUtil]::getInstance_0()
        if ($basicColorUtil.isAlpha) {
            if ($basicColorUtil.ffOpaque) {
                $tempValue = ($alphaValue -bor $value_l)
            } else {
                $tempValue = (0x00000000 -bor $value_l)
            }
        } else {
            $tempValue = $value_l
        }
        $alphaInt = (((([int]$tempValue -shr 24)) -band 255))
        $this.alpha = [JR]::i16($alphaInt)
        $this.alphaComponent = [JR]::f32(([JR]::f32($alphaInt)) / 255.0)
        $redInt = (((([int]$tempValue -shr 16)) -band 255))
        $this.red = [JR]::i16($redInt)
        $this.redComponent = [JR]::f32(([JR]::f32($redInt)) / 255.0)
        $greenInt = (((([int]$tempValue -shr 8)) -band 255))
        $this.green = [JR]::i16($greenInt)
        $this.greenComponent = [JR]::f32(([JR]::f32($greenInt)) / 255.0)
        $blueInt = ((($tempValue) -band 255))
        $this.blue = [JR]::i16($blueInt)
        $this.blueComponent = [JR]::f32(([JR]::f32($blueInt)) / 255.0)
        $this.value = $tempValue
        return $this
    }
    [object] intValue_0() {
        return $this.value
        return $null
    }
    [object] toInt_0() {
        return $this.value
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('BasicColor: ')
        $stringBuffer.append_1('Alpha: ')
        $stringBuffer.appendshort_1($this.alpha)
        $stringBuffer.append_1(' Red: ')
        $stringBuffer.appendshort_1($this.red)
        $stringBuffer.append_1(' Green: ')
        $stringBuffer.appendshort_1($this.green)
        $stringBuffer.append_1(' Blue: ')
        $stringBuffer.appendshort_1($this.blue)
        $stringBuffer.append_1(' Value: ')
        $stringBuffer.appendint_1($this.value)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getRedComponent_0() {
        return $this.redComponent
        return $null
    }
    [object] getGreenComponent_0() {
        return $this.greenComponent
        return $null
    }
    [object] getBlueComponent_0() {
        return $this.blueComponent
        return $null
    }
    [object] getAlphaComponent_0() {
        return $this.alphaComponent
        return $null
    }
}


