# Generated Code Do Not Modify
# package org.allbinary.animation.text

class CustomTextBoxIndexedAnimation : IndexedAnimation {
    static [string] $jinterfaces = ' RawKeyEventListener UpdateMyFontInterface TextInterface '
    [object] $customTextBox = $null
    [object] $lastText = $null
    [object] $hasChanged = $false
    [object] $textChangeListener = $null

    [void] initFields_CustomTextBoxIndexedAnimation() {
        $this.lastText = [StringUtil]::getInstance_0().INIT_STRING
        $this.hasChanged = $true
        $this.textChangeListener = [TextChangeListener]::getInstance_0()
    }
    [object] jinit_CustomTextBoxIndexedAnimation_1($customTextBox_l) {
        $this.jinit_IndexedAnimation_1([AnimationBehavior]::getInstance_0())
        $this.initFields_CustomTextBoxIndexedAnimation()
        $this.customTextBox = $customTextBox_l
        return $this
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.customTextBox.getTextFieldItem_0().setForegroundBasicColorP_1($basicColor_l)
    }
    [void] setBackgroundBasicColorP_1($basicColor_l) {
        $this.customTextBox.getTextFieldItem_0().setBackgroundBasicColorP_1($basicColor_l)
    }
    [void] setTextWithOnMeasure_2($text, $textChangeListener_l) {
        $this.setText_1($text)
        $this.textChangeListener = $textChangeListener_l
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.textChangeListener.onMeasure_0()
        $this.textChangeListener = [TextChangeListener]::getInstance_0()
    }
    [void] setText_1($text) {
        if ((-not [JR]::eq($this.lastText, $text))) {
            $this.hasChanged = $true
            $this.lastText = $text
            $this.customTextBox.getTextFieldItem_0().setString_1($text)
        }
    }
    [object] getText_0() {
        return $this.customTextBox.getTextFieldItem_0().getString_0()
        return $null
    }
    [void] onEventRaw_3($keyCode, $deviceId, $repeated) {
        $this.customTextBox.onEventRaw_3($keyCode, $deviceId, $repeated)
    }
    [object] getFontHeight_0() {
        return $this.customTextBox.getTextFieldItem_0().getFontHeight_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.customTextBox.paintXY_3($graphics, $x, $y)
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
    }
    [object] getWidth_0() {
        return ([IndexedAnimation]$this).getWidth_0()
        return $null
    }
}


