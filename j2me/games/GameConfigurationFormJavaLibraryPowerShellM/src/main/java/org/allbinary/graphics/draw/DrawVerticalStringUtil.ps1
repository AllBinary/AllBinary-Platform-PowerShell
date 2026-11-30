# Generated Code Do Not Modify
# package org.allbinary.graphics.draw

class DrawVerticalStringUtil : JObject {
    [object] $EMPTY_STRING = $null
    [object] $anchor = 0
    [object] $charHeight = 0
    [object] $offsetY = 0
    [object] $offsetXArray = $null
    static [object] $instance = $null

    static DrawVerticalStringUtil() {
        [DrawVerticalStringUtil]::instance = [DrawVerticalStringUtil]::new().jinit_DrawVerticalStringUtil_0()
    }

    [void] initFields_DrawVerticalStringUtil() {
        $this.EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.anchor = [Anchor]::TOP_LEFT
        $this.offsetXArray = [NullUtil]::getInstance_0().NULL_INT_ARRAY
    }

    [object] jinit_DrawVerticalStringUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_DrawVerticalStringUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [DrawVerticalStringUtil]::instance
        return $null
    }
    [void] updateMeasurement_2($graphics, $string) {
        $openGLFeatureUtil = [OpenGLFeatureUtil]::getInstance_0()
        $font = $graphics.getFont_0()
        $this.charHeight = $font.getHeight_0()
        $this.offsetY = 0
        if ([J2MEUtil]::isHTML_0()) {
            $this.charHeight = [JR]::i32($this.charHeight + 1)
        } elseif ($openGLFeatureUtil.isAnyThreed_0()) {
            $this.charHeight = [JR]::i32($this.charHeight + 2)
            if ([AndroidUtil]::isAndroid_0()) {
            } else {
                $this.offsetY = [JR]::i32(2 + ([JR]::idiv([JR]::imul($this.charHeight, 2), 3)))
            }
        }
        $size = $string.length_0()
        $aChar = 0
        $offsetXArray_l = [int[]]::new($size)
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $aChar = $string.charAt_1($index)
            if ($openGLFeatureUtil.isAnyThreed_0()) {
                $offsetXArray_l[$index] = [JR]::idiv($font.charWidth_1($aChar), 2)
            }
        }
        $this.offsetXArray = $offsetXArray_l
    }
    [void] paintVerticle_5($graphics, $string, $x, $y, $anchor_l) {
        $size = $string.length_0()
        $aChar = 0
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $aChar = $string.charAt_1($index)
            $graphics.drawChar_4($aChar, [JR]::i32($x + $this.offsetXArray[$index]), [JR]::i32([JR]::i32($y + ([JR]::imul($this.charHeight, $index))) + $this.offsetY), $anchor_l)
        }
    }
    [void] drawCenterString_6($graphics, $string, $offset, $length, $x, $y) {
        $width = (([int]$graphics.getFont_0().substringWidth_3($string, $offset, $length) -shr 1))
        try {
            $graphics.drawSubstring_6($string, $offset, $length, [JR]::i32($x - $width), $y, $this.anchor)
        } catch {
            $jcaughtN68497 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68497, [Exception])) {
                $e = $jcaughtN68497
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Exception: stringLength: ').appendint_1($string.length_0()).append_1(' offset: ').appendint_1($offset).append_1(' currentLength: ').appendint_1($length).toString_0(), $this, 'drawCenterString')
            } else {
                throw $jcaughtN68497
            }
        }
    }
    [void] drawCenterStrings_5($graphics, $stringArray, $maxWidth, $x, $y) {
        $extraLines = 0
        $index = 0
        for (; ($index -lt $stringArray.Length); $index++) {
            $string = $stringArray[$index]
            if ((-not [JR]::eq($string, $this.EMPTY_STRING))) {
                $width = $graphics.getFont_0().stringWidth_1($string)
                $minTotalLines = 1
                if (($width -gt $maxWidth)) {
                    $minTotalLines = [JR]::i32(([JR]::idiv($width, $maxWidth)) + 1)
                }
                $linePortion = [JR]::idiv($string.length_0(), $minTotalLines)
                $offset = 0
                $currentLength = $linePortion
                $size = $string.length_0()
                while (($offset -lt $size)) {
                    if (([JR]::i32($offset + $currentLength) -gt $size)) {
                        $currentLength = [JR]::i32($size - $offset)
                    }
                    if (([JR]::i32($offset + $currentLength) -ne $size)) {
                        while ((($currentLength -gt 0) -and (-not [JR]::eq($stringArray[$index].charAt_1([JR]::i32($offset + $currentLength)), 32)))) {
                            $currentLength--
                        }
                        if (($currentLength -le 4)) {
                            $currentLength = $linePortion
                        }
                    }
                    $this.drawCenterString_6($graphics, $string, $offset, $currentLength, $x, [JR]::i32($y + ([JR]::imul(([JR]::i32($index + ($extraLines++))), $this.charHeight))))
                    $offset = [JR]::i32($offset + $currentLength)
                    $currentLength = $linePortion
                }
                $extraLines--
            }
        }
    }
}


