# Generated Code Do Not Modify
# package org.allbinary.graphics.draw

class CanvasDrawLineString : JObject {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $drawStringUtil = $null
    [object] $myFontProcessor = $null
    [object] $x = 0
    [object] $y = 0
    [object] $fontHeight = 0
    static [object] $NULL_CANVAS_DRAW_LINE_STRING = $null

    static CanvasDrawLineString() {
        [CanvasDrawLineString]::NULL_CANVAS_DRAW_LINE_STRING = [CanvasDrawLineString]::new().jinit_CanvasDrawLineString_2(0, 0)
    }

    [void] initFields_CanvasDrawLineString() {
        $this.drawStringUtil = [DrawStringUtil]::getInstance_0()
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.fontHeight = 0
    }
    [object] jinit_CanvasDrawLineString_2($x_l, $y_l) {
        $this.jinit_JObject_0()
        $this.initFields_CanvasDrawLineString()
        $this.x = $x_l
        $this.y = $y_l
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.fontHeight = $font.getHeight_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] paint_3($graphics, $string, $line) {
        $this.myFontProcessor.process_1($graphics)
        $this.drawStringUtil.drawCenterString_6($graphics, $string, 0, $string.length_0(), $this.x, [JR]::i32($this.y + ([JR]::imul($line, $this.fontHeight))))
    }
}


