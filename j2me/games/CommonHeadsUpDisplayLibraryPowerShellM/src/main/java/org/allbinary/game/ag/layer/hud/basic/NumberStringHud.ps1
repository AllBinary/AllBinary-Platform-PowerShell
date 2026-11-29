# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic

class NumberStringHud : BasicHud {
    static [string] $jinterfaces = ' PaintableInterface '
    [object] $primitiveLongUtil = $null
    [object] $prependString = $null
    [object] $PREPEND_STRING = $null
    [object] $value = 0
    [object] $max = 0
    [object] $offset = 0
    [object] $valueString = $null
    [object] $valueTotalDigits = 0

    [void] initFields_NumberStringHud() {
    }
    [object] jinit_NumberStringHud_6($prependString_l, $max_l, $location_l, $direction_l, $bufferZone_l, $basicColor_l) {
        $this.jinit_BasicHud_4($location_l, $direction_l, $bufferZone_l, $basicColor_l)
        $this.initFields_NumberStringHud()
        $this.prependString = $prependString_l
        $this.PREPEND_STRING = $prependString_l.toCharArray_0()
        $this.valueString = [PrimitiveLongSingleton]::getInstance_0().NUMBER_CHAR_ARRAYS[0]
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1([JR]::i32($max_l + 1))
        $this.max = $max_l
        $this.value = 0
        if (($direction_l -eq 0)) {
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_1([BasicHudFactory]::getInstance_0().DIRECTION_EXCEPTION))
        }
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.offset = [JR]::i32($font.stringWidth_1($this.prependString) + [MyFontProcessor]::defaultCharWidth_1($font))
        ([BasicHud]$this).updateMeasurement_1($graphics)
    }
    [object] get_0() {
        return $this.value
        return $null
    }
    [void] add_1($value_l) {
        $this.set_1([JR]::i32($this.value + $value_l))
    }
    [void] set_1($value_l) {
        $this.value = $value_l
        if (($this.value -gt $this.max)) {
            $this.value = 0
        }
        $this.valueString = $this.primitiveLongUtil.getCharArray_1($this.value)
        $this.valueTotalDigits = $this.primitiveLongUtil.getCurrentTotalDigits_0()
    }
    [void] reduce_1($value_l) {
        $this.set_1([JR]::i32($this.value - $value_l))
    }
    [void] paint_1($graphics) {
        ([BasicHud]$this).paintDX_8($graphics, $this.PREPEND_STRING, 0, $this.PREPEND_STRING.Length, $this.valueString, 0, $this.valueTotalDigits, $this.offset)
    }
    [void] paintXY_3($graphics, $x_l, $y_l) {
        $this.myFontProcessor.process_1($graphics)
        $charArray = $this.PREPEND_STRING
        $len = $this.PREPEND_STRING.Length
        $charArray2 = $this.valueString
        $len2 = $this.valueTotalDigits
        $this.basicSetColorUtil.setBasicColorP_2($graphics, $this.getBasicColorP_0())
        $graphics.drawChars_6($charArray, 0, $len, $x_l, $y_l, 0)
        $graphics.drawChars_6($charArray2, 0, $len2, [JR]::i32($x_l - $this.offset), $y_l, 0)
    }
    [void] paintThreed_1($graphics) {
    }
}


