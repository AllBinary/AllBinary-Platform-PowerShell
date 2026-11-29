# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class CommonButtons : JObject {
    [object] $STANDARD_BUTTON_SIZE = 0
    [object] $NORMAL_BUTTON = $null
    [object] $LARGE_BUTTON = $null
    static [object] $instance = $null

    static CommonButtons() {
        [CommonButtons]::instance = [CommonButtons]::new().jinit_CommonButtons_0()
    }

    [void] initFields_CommonButtons() {
    }
    static [object] getInstance_0() {
        return [CommonButtons]::instance
        return $null
    }
    [object] jinit_CommonButtons_0() {
        $this.jinit_JObject_0()
        $this.initFields_CommonButtons()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $commonButtonSize = 128
        while (($commonButtonSize -gt 64)) {
            $totalColumns = [JR]::idiv($displayInfo.getLastWidth_0(), $commonButtonSize)
            $totalRows = [JR]::idiv($displayInfo.getLastHeight_0(), $commonButtonSize)
            $max = $totalColumns
            if (($totalRows -gt $max)) {
                $max = $totalRows
            }
            if (($max -gt 9)) {
                break
            }
            $commonButtonSize = ([int]$commonButtonSize -shr 1)
        }
        $this.STANDARD_BUTTON_SIZE = $commonButtonSize
        $this.NORMAL_BUTTON = [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, $this.STANDARD_BUTTON_SIZE, $this.STANDARD_BUTTON_SIZE)
        $this.LARGE_BUTTON = [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, ([int]$this.STANDARD_BUTTON_SIZE -shl 1), ([int]$this.STANDARD_BUTTON_SIZE -shl 1))
        return $this
    }
}


