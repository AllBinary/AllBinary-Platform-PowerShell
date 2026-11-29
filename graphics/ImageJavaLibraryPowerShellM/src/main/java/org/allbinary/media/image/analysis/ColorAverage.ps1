# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis

class ColorAverage : JObject {
    [object] $avgRed = 0.0
    [object] $avgGreen = 0.0
    [object] $avgBlue = 0.0

    [void] initFields_ColorAverage() {
    }
    [object] jinit_ColorAverage_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorAverage()
        $this.setAvgRed_1(0)
        $this.setAvgGreen_1(0)
        $this.setAvgBlue_1(0)
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('getAvgRed(): ')
        $stringBuffer.appendfloat_1($this.getAvgRed_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1('getAvgRed(): ')
        $stringBuffer.appendfloat_1($this.getAvgRed_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1('getAvgGreen(): ')
        $stringBuffer.appendfloat_1($this.getAvgGreen_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getAvgRed_0() {
        return $this.avgRed
        return $null
    }
    [void] setAvgRed_1($avgRed_l) {
        $this.avgRed = $avgRed_l
    }
    [object] getAvgGreen_0() {
        return $this.avgGreen
        return $null
    }
    [void] setAvgGreen_1($avgGreen_l) {
        $this.avgGreen = $avgGreen_l
    }
    [object] getAvgBlue_0() {
        return $this.avgBlue
        return $null
    }
    [void] setAvgBlue_1($avgBlue_l) {
        $this.avgBlue = $avgBlue_l
    }
}


