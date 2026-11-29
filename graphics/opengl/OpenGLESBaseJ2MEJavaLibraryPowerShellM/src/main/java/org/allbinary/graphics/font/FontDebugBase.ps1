# Generated Code Do Not Modify
# package org.allbinary.graphics.font

class FontDebugBase : JObject {
    [object] $SET_FONT = $null
    static [object] $instanceBase = $null

    static FontDebugBase() {
        [FontDebugBase]::instanceBase = [FontDebugBase]::new().jinit_FontDebugBase_0()
    }

    [void] initFields_FontDebugBase() {
        $this.SET_FONT = 'setFont'
    }

    [object] jinit_FontDebugBase_0() {
        $this.jinit_JObject_0()
        $this.initFields_FontDebugBase()
        return $this
    }
    static [object] getInstance_0() {
        return [FontDebugBase]::instanceBase
        return $null
    }
    [void] debugMetrics_4($currentFont, $convertedTextSize, $displayMetrics, $stringBuffer) {
    }
    [void] debugDpi_2($densityDpi, $stringBuffer) {
    }
    [void] debugDimension_4($currentFont, $convertedTextSize, $longestDimensionTotalPixels, $stringBuffer) {
    }
}


