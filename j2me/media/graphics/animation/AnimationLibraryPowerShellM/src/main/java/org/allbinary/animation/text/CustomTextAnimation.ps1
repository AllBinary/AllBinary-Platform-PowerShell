# Generated Code Do Not Modify
# package org.allbinary.animation.text

class CustomTextAnimation : TextAnimation {
    static [string] $jinterfaces = ' TextInterface '
    [object] $fontDebugFactory = $null
    [object] $fontSize = 0
    [object] $font = $null
    [object] $lastText = $null
    [object] $hasChanged = $false
    [object] $textWidth = 0

    [void] initFields_CustomTextAnimation() {
        $this.fontDebugFactory = [FontDebugFactory]::getInstance_0()
        $this.lastText = [StringUtil]::getInstance_0().INIT_STRING
        $this.hasChanged = $true
    }
    [object] jinit_CustomTextAnimation_3($text, $fontSize_l, $animationBehavior) {
        $this.jinit_TextAnimation_2($text, $animationBehavior)
        $this.initFields_CustomTextAnimation()
        $this.fontSize = $fontSize_l
        $this.font = [Font]::getFont_3([Font]::FACE_SYSTEM, [Font]::STYLE_PLAIN, $fontSize_l)
        return $this
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.myFontProcessor.process_1($graphics)
        $existingFont = $graphics.getFont_0()
        $this.fontDebugFactory.setFont_2($this.font, $graphics)
        ([TextAnimation]$this).paintXYNoUpdate_3($graphics, $x, $y)
        $this.fontDebugFactory.setFont_2($existingFont, $graphics)
    }
    [void] setScale_2($scaleX, $scaleY) {
        if (($scaleX -ne $scaleY)) {
            throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        }
        $this.hasChanged = $true
        $this.font = [Font]::getFont_3([Font]::FACE_SYSTEM, [Font]::STYLE_PLAIN, [JR]::d2i(([JR]::f32([JR]::f32($this.fontSize) * $scaleX))))
    }
    [void] setTextWithOnMeasure_2($text, $textChangeListener_l) {
        ([TextAnimation]$this).setTextWithOnMeasure_2($text, $textChangeListener_l)
    }
    [void] setText_1($text) {
        if ((-not [JR]::eq($this.lastText, $text))) {
            $this.hasChanged = $true
            $this.lastText = $text
            ([TextAnimation]$this).setText_1($text)
        }
    }
    [object] getText_0() {
        return $this.lastText
        return $null
    }
    [object] getWidth_0() {
        if ($this.hasChanged) {
            $this.textWidth = $this.font.stringWidth_1($this.textArrayP[0])
            $this.hasChanged = $false
        }
        return $this.textWidth
        return $null
    }
    [object] getFontHeight_0() {
        return $this.font.getHeight_0()
        return $null
    }
}


