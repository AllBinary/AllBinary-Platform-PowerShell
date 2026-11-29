# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonsMappingPaintable : Paintable {
    [object] $logUtil = $null
    [object] $foregroundColor = 0
    [object] $paintableTable = $null
    [object] $touchButtonLocationHelper = $null

    [void] initFields_TouchButtonsMappingPaintable() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.paintableTable = [JR]::newArray2('object', 0, 0)
        $this.touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
    }
    [object] jinit_TouchButtonsMappingPaintable_1($basicColor) {
        $this.jinit_Paintable_0()
        $this.initFields_TouchButtonsMappingPaintable()
        $this.foregroundColor = $basicColor.intValue_0()
        $this.init_0()
        return $this
    }
    [void] init_0() {
        try {
            $this.paintableTable = $this.createPaintableTable_0()
        } catch {
            $jcaughtN69926 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69926, [Exception])) {
                $e = $jcaughtN69926
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'updateRectangle', $e)
            } else {
                throw $jcaughtN69926
            }
        }
    }
    [object] createPaintableTable_0() {
        $totalColumns = $this.touchButtonLocationHelper.getTotalColumns_0()
        $totalRows = $this.touchButtonLocationHelper.getTotalRows_0()
        $paintableTable_l = [JR]::newArray2('object', $totalColumns, $totalRows)
        $cellPositionFactory = [CellPositionFactory]::getInstance_0()
        $commonButtons = [CommonButtons]::getInstance_0()
        $index = [JR]::i32($totalColumns - 1)
        for (; ($index -ge 0); $index--) {
            $rowIndex = [JR]::i32($totalRows - 1)
            for (; ($rowIndex -ge 0); $rowIndex--) {
                $this.paintableTable[$index][$rowIndex] = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().NONE, [TouchButtonBlankResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $cellPositionFactory.getInstanceColRow_2($index, $rowIndex), $this.touchButtonLocationHelper.getColumnsRemainderHalf_0(), $this.touchButtonLocationHelper.getRowsRemainderHalf_0())
            }
        }
        return $paintableTable_l
        return $null
    }
    [void] paint_1($graphics) {
        $totalColumns = $this.touchButtonLocationHelper.getTotalColumns_0()
        $totalRows = $this.touchButtonLocationHelper.getTotalRows_0()
        $index = [JR]::i32($totalColumns - 1)
        for (; ($index -ge 0); $index--) {
            $rowIndex = [JR]::i32($totalRows - 1)
            for (; ($rowIndex -ge 0); $rowIndex--) {
                $this.paintableTable[$index][$rowIndex].paint_1($graphics)
            }
        }
    }
}


