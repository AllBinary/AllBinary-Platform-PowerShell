# Generated Code Do Not Modify
# package org.allbinary.graphics.draw

class KeyValueDrawString : JObject {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $myFontProcessor = $null
    [object] $LABEL = $null
    [object] $labelX = 0
    [object] $valueX = 0
    [object] $value = $null

    [void] initFields_KeyValueDrawString() {
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.value = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_KeyValueDrawString_2($label_l, $x) {
        $this.jinit_JObject_0()
        $this.initFields_KeyValueDrawString()
        $this.LABEL = $label_l
        $this.labelX = $x
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $labelWidth = [JR]::i32($graphics.getFont_0().stringWidth_1($this.LABEL) - $this.LABEL.length_0())
        $this.valueX = [JR]::i32($labelWidth + $this.labelX)
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] paint_2($graphics, $y) {
        $this.myFontProcessor.process_1($graphics)
        $graphics.drawString_4($this.LABEL, $this.labelX, $y, 0)
        $graphics.drawString_4($this.value, $this.valueX, $y, 0)
    }
    [void] update_1($value_l) {
        $this.value = $value_l
    }
}


