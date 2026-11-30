# Generated Code Do Not Modify
# package org.allbinary.graphics.draw

class DrawStringUtil : JObject {
    [object] $EMPTY_STRING = $null
    [object] $anchor = 0
    static [object] $instance = $null

    static DrawStringUtil() {
        [DrawStringUtil]::instance = [DrawStringUtil]::new().jinit_DrawStringUtil_0()
    }

    [void] initFields_DrawStringUtil() {
        $this.EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.anchor = [Anchor]::TOP_LEFT
    }

    [object] jinit_DrawStringUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_DrawStringUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [DrawStringUtil]::instance
        return $null
    }
    [void] drawCenterString_6($graphics, $string, $offset, $length, $x, $y) {
        $width = (([int]$graphics.getFont_0().substringWidth_3($string, $offset, $length) -shr 1))
        try {
            $graphics.drawSubstring_6($string, $offset, $length, [JR]::i32($x - $width), $y, $this.anchor)
        } catch {
            $jcaughtN67102 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67102, [Exception])) {
                $e = $jcaughtN67102
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Exception: stringLength: ').appendint_1($string.length_0()).append_1(' offset: ').appendint_1($offset).append_1(' currentLength: ').appendint_1($length).toString_0(), $this, 'drawCenterString')
            } else {
                throw $jcaughtN67102
            }
        }
    }
    [void] drawCenterStrings_6($graphics, $stringArray, $maxWidth, $charHeight, $x, $y) {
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
                    $this.drawCenterString_6($graphics, $string, $offset, $currentLength, $x, [JR]::i32($y + ([JR]::imul(([JR]::i32($index + ($extraLines++))), $charHeight))))
                    $offset = [JR]::i32($offset + $currentLength)
                    $currentLength = $linePortion
                }
                $extraLines--
            }
        }
    }
}


