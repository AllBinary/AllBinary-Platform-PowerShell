# Generated Code Do Not Modify
# package org.allbinary.animation.text

class TextAnimation : IndexedAnimation {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $updateMyFontProcessor = $null
    [object] $myFontProcessor = $null
    [object] $textArrayP = $null
    [object] $anchor = 0
    [object] $fontHeight = 0
    [object] $offsetY = 0
    [object] $textChangeListener = $null

    [void] initFields_TextAnimation() {
        $this.updateMyFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.myFontProcessor = $this.updateMyFontProcessor
        $this.textArrayP = [StringUtil]::getInstance_0().ONE_EMPTY_STRING_ARRAY
        $this.anchor = [Anchor]::TOP_LEFT
        $this.fontHeight = 0
        $this.offsetY = 0
        $this.textChangeListener = [TextChangeListener]::getInstance_0()
    }
    [object] jinit_TextAnimation_2($text, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_TextAnimation()
        $this.setText_1($text)
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.fontHeight = $font.getHeight_0()
        $adjustedFontHeight = [JR]::d2i((-(([double]($this.fontHeight) * 2.00))))
        $this.offsetY = $(if ([SWTJOGLProcessor]::getInstance_0().isJOGL_0()) { ,($adjustedFontHeight) } else { ,(0) })
        $this.textChangeListener.onMeasure_0()
        $this.textChangeListener = [TextChangeListener]::getInstance_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.myFontProcessor.process_1($graphics)
        $this.paintXYNoUpdate_3($graphics, $x, $y)
    }
    [void] paintXYNoUpdate_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
        $size = $this.textArrayP.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $graphics.drawString_4($this.textArrayP[$index], $x, [JR]::i32([JR]::i32($y + $this.offsetY) + ([JR]::imul($index, $this.fontHeight))), $this.anchor)
        }
    }
    [void] setTextWithOnMeasure_2($text, $textChangeListener_l) {
        $this.setText_1($text)
        $this.textChangeListener = $textChangeListener_l
    }
    [void] setText_1($text) {
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        if (($text.length_0() -gt 0)) {
            $index = 0
            $startIndex = 0
            $endIndex = 0
            while (($index -ge 0)) {
                $startIndex = $index
                $index = $text.indexOf_2(10, $startIndex)
                $endIndex = $index
                if (($index -lt 0)) {
                    $endIndex = $text.length_0()
                }
                $list.add_1($text.substring_2($startIndex, $endIndex))
                if (($index -lt 0)) {
                    break
                }
                $index++
            }
        }
        if (($list.size_0() -gt 0)) {
            $textArray = [object[]]::new($list.size_0())
            $size = $list.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $textArray[$index] = $list.get_1($index)
            }
            $this.textArrayP = $textArray
        } else {
            $this.textArrayP = [StringUtil]::getInstance_0().ONE_EMPTY_STRING_ARRAY
        }
        $this.myFontProcessor = $this.updateMyFontProcessor
    }
    [object] getTextArray_0() {
        return $this.textArrayP
        return $null
    }
    [object] getFontHeight_0() {
        return $this.fontHeight
        return $null
    }
}


