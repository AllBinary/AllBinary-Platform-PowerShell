# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonLocationHelper : JObject {
    [object] $totalColumns = 0
    [object] $totalRows = 0
    [object] $columnsRemainder = 0
    [object] $rowsRemainder = 0
    [object] $columnsRemainderHalf = 0
    [object] $rowsRemainderHalf = 0

    [void] initFields_TouchButtonLocationHelper() {
    }
    [object] jinit_TouchButtonLocationHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchButtonLocationHelper()
        $buttonSize = [CommonButtons]::getInstance_0().STANDARD_BUTTON_SIZE
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.totalColumns = [JMath]::round_1([JR]::f32([JR]::f32($displayInfo.getLastWidth_0()) / [JR]::f32($buttonSize)))
        $this.totalRows = [JMath]::round_1([JR]::f32([JR]::f32($displayInfo.getLastHeight_0()) / [JR]::f32($buttonSize)))
        $this.columnsRemainder = ($displayInfo.getLastWidth_0() % $buttonSize)
        $this.columnsRemainderHalf = (([int]$this.columnsRemainder -shr 1))
        $this.rowsRemainder = ($displayInfo.getLastHeight_0() % $buttonSize)
        $this.rowsRemainderHalf = (([int]$this.rowsRemainder -shr 1))
        return $this
    }
    [object] getTotalColumns_0() {
        return $this.totalColumns
        return $null
    }
    [object] getTotalRows_0() {
        return $this.totalRows
        return $null
    }
    [object] getColumnsRemainder_0() {
        return $this.columnsRemainder
        return $null
    }
    [object] getRowsRemainder_0() {
        return $this.rowsRemainder
        return $null
    }
    [object] getColumnsRemainderHalf_0() {
        return $this.columnsRemainderHalf
        return $null
    }
    [object] getRowsRemainderHalf_0() {
        return $this.rowsRemainderHalf
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('totalColumns: ')
        $stringBuffer.appendint_1($this.totalColumns)
        $stringBuffer.append_1(' totalRows: ')
        $stringBuffer.appendint_1($this.totalRows)
        $stringBuffer.append_1(' columnsRemainder: ')
        $stringBuffer.appendint_1($this.columnsRemainder)
        $stringBuffer.append_1(' rowsRemainder: ')
        $stringBuffer.appendint_1($this.rowsRemainder)
        $stringBuffer.append_1(' columnsRemainderHalf: ')
        $stringBuffer.appendint_1($this.columnsRemainderHalf)
        $stringBuffer.append_1(' rowsRemainderHalf: ')
        $stringBuffer.appendint_1($this.rowsRemainderHalf)
        return $stringBuffer.toString_0()
        return $null
    }
}


