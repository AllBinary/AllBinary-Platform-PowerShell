# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class CustomTextBox : GameCommandCanvas {
    static [string] $jinterfaces = ' RawKeyEventListener '
    [object] $textFieldItem = $null
    [object] $inputFactory = $null

    [void] initFields_CustomTextBox() {
        $this.inputFactory = [InputFactory]::getInstance_0()
    }
    [object] jinit_CustomTextBox_8($cmdListener, $label, $text, $maxSize, $constraints, $font, $backgroundBasicColor_l, $foregroundBasicColor_l) {
        $this.jinit_GameCommandCanvas_4($cmdListener, $label, $backgroundBasicColor_l, $foregroundBasicColor_l)
        $this.initFields_CustomTextBox()
        $stringUtil_l = [StringUtil]::getInstance_0()
        $textFieldItem_l = [ABTextFieldItem]::new().jinit_ABTextFieldItem_10($this, [TextItemVisitor]::new().jinit_TextItemVisitor_0(), $stringUtil_l.EMPTY_STRING, $stringUtil_l.EMPTY_STRING, $maxSize, 0, $stringUtil_l.EMPTY_STRING, $font, $backgroundBasicColor_l, $foregroundBasicColor_l)
        $textFieldItem_l.setString_1($text)
        $this.textFieldItem = $textFieldItem_l
        $this.setTitle_1($label)
        return $this
    }
    [void] submit_0() {
    }
    [void] onEventRaw_3($keyCode, $deviceId, $repeated) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.START).appendint_1($keyCode).toString_0(), $this, 'onEvent')
        $this.keyPressedByDevice_2($keyCode, $deviceId)
    }
    [void] keyPressed_1($keyCode) {
        $this.keyPressedByDevice_2($keyCode, 0)
    }
    [void] keyReleased_1($keyCode) {
        $this.keyReleasedByDevice_2($keyCode, 0)
    }
    [void] keyRepeated_1($keyCode) {
        $this.keyRepeatedByDevice_2($keyCode, 0)
    }
    [void] keyPressedByDevice_2($keyCode, $deviceId) {
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().SPACE).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.KEY_PRESSED)
            $platformKeyFactory = [PlatformKeyFactory]::getInstance_0()
            $input_ = $this.inputFactory.getInstanceById_1($keyCode)
            if ($platformKeyFactory.isSubmission_1($input_)) {
                $this.submit_0()
            } else {
                $this.textFieldItem.keyPressed_1($keyCode)
            }
        } catch {
            $jcaughtN84472 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84472, [Exception])) {
                $e = $jcaughtN84472
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.KEY_PRESSED, $e)
            } else {
                throw $jcaughtN84472
            }
        }
    }
    [void] keyReleasedByDevice_2($keyCode, $deviceId) {
    }
    [void] paint_1($graphics) {
        $graphics.setColor_1($this.backgroundColor)
        $graphics.fillRect_4(0, 0, $this.displayInfo.getLastWidth_0(), $this.displayInfo.getLastHeight_0())
        $graphics.setColor_1($this.foregroundColor)
        if ((-not [J2MEUtil]::isJ2ME_0())) {
            $graphics.drawString_4($this.getTitle_0(), 8, 1, 0)
        }
        $this.paintXY_3($graphics, 8, [JR]::i32($graphics.getFont_0().getHeight_0() + 2))
        ([GameCommandCanvas]$this).paint_1($graphics)
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.textFieldItem.paintXY_3($graphics, $x, $y)
    }
    [object] getTextFieldItem_0() {
        return $this.textFieldItem
        return $null
    }
}


