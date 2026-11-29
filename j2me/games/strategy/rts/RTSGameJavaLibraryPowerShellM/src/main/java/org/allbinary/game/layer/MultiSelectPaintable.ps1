# Generated Code Do Not Modify
# package org.allbinary.game.layer

class MultiSelectPaintable : SelectionHudPaintable {
    [object] $rootNameList = $null
    [object] $totalCharArray = $null
    [object] $rootNamesString = $null
    [object] $TOTAL = $null
    [object] $backgroundColor = 0
    [object] $totalWidth = 0
    [object] $textLine2Y = 0

    [void] initFields_MultiSelectPaintable() {
        $this.rootNameList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.totalCharArray = [NullUtil]::getInstance_0().NULL_CHAR_ARRAY
        $this.rootNamesString = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.TOTAL = 'Total Selected: '
        $this.backgroundColor = [BasicColorFactory]::getInstance_0().GREY.intValue_0()
    }
    [object] jinit_MultiSelectPaintable_0() {
        $this.jinit_SelectionHudPaintable_0()
        $this.initFields_MultiSelectPaintable()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        ([SelectionHudPaintable]$this).updateMeasurement_1($graphics)
        $font = $graphics.getFont_0()
        $this.totalWidth = $font.stringWidth_1($this.TOTAL)
        $this.textLine2Y = (($this.y + $font.getHeight_0()))
    }
    [void] update_1($list) {
        $this.clear_0()
        $size = $list.size_0()
        $this.totalCharArray = $this.getPrimitiveLongUtil_0().getCharArray_1($size)
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $rtsLayer = $list.get_1($index)
            if ((-not $this.rootNameList.contains_1($rtsLayer.getRootName_0()))) {
                $this.rootNameList.add_1($rtsLayer.getRootName_0())
            }
        }
        $COMMA_SEP = [CommonSeps]::getInstance_0().COMMA_SEP
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $index = [JR]::i32($this.rootNameList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $rootName = $this.rootNameList.get_1($index)
            $stringBuffer.append_1($rootName)
            if (($index -ne 0)) {
                $stringBuffer.append_1($COMMA_SEP)
            }
        }
        $this.rootNamesString = $stringBuffer.toString_0()
    }
    [void] clear_0() {
        $this.rootNameList.clear_0()
    }
    [void] paint_1($graphics) {
        $graphics.setColor_1($this.backgroundColor)
        $graphics.drawRect_4($this.getX_0(), $this.y, $this.getWidth_0(), $this.getHeight_0())
        $graphics.setColor_1($this.getColor_0())
        $graphics.drawString_4($this.TOTAL, $this.textX, $this.y, 0)
        $graphics.drawChars_6($this.totalCharArray, 0, $this.getPrimitiveLongUtil_0().getCurrentTotalDigits_0(), ($this.textX + $this.totalWidth), $this.y, 0)
        $graphics.drawString_4($this.rootNamesString, $this.textX, $this.textLine2Y, 0)
    }
}


