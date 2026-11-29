# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis

class ColorRange : JObject {
    static [string] $jinterfaces = ' ColorRangeInterface '
    [object] $minRed = 0
    [object] $maxRed = 0
    [object] $minGreen = 0
    [object] $maxGreen = 0
    [object] $minBlue = 0
    [object] $maxBlue = 0

    [void] initFields_ColorRange() {
    }
    [object] jinit_ColorRange_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorRange()
        $this.minRed = 0
        $this.maxRed = 0
        $this.minGreen = 0
        $this.maxGreen = 0
        $this.minBlue = 0
        $this.maxBlue = 0
        return $this
    }
    [object] getMinRed_0() {
        return $this.minRed
        return $null
    }
    [void] setMinRed_1($minRed_l) {
        $this.minRed = $minRed_l
    }
    [object] getMaxRed_0() {
        return $this.maxRed
        return $null
    }
    [void] setMaxRed_1($maxRed_l) {
        $this.maxRed = $maxRed_l
    }
    [object] getMinGreen_0() {
        return $this.minGreen
        return $null
    }
    [void] setMinGreen_1($minGreen_l) {
        $this.minGreen = $minGreen_l
    }
    [object] getMaxGreen_0() {
        return $this.maxGreen
        return $null
    }
    [void] setMaxGreen_1($maxGreen_l) {
        $this.maxGreen = $maxGreen_l
    }
    [object] getMinBlue_0() {
        return $this.minBlue
        return $null
    }
    [void] setMinBlue_1($minBlue_l) {
        $this.minBlue = $minBlue_l
    }
    [object] getMaxBlue_0() {
        return $this.maxBlue
        return $null
    }
    [void] setMaxBlue_1($maxBlue_l) {
        $this.maxBlue = $maxBlue_l
    }
    [object] isInRange_1($color) {
        if ((((((($color.getRed_0() -ge $this.getMinRed_0()) -and ($color.getRed_0() -le $this.getMaxRed_0())) -and ($color.getGreen_0() -ge $this.getMinGreen_0())) -and ($color.getGreen_0() -le $this.getMaxGreen_0())) -and ($color.getBlue_0() -ge $this.getMinBlue_0())) -and ($color.getBlue_0() -le $this.getMaxBlue_0()))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('getMinRed(): ')
        $stringBuffer.appendint_1($this.getMinRed_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1('getMaxRed(): ')
        $stringBuffer.appendint_1($this.getMaxRed_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1('getMinGreen(): ')
        $stringBuffer.appendint_1($this.getMinGreen_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1('getMaxGreen(): ')
        $stringBuffer.appendint_1($this.getMaxGreen_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1('getMinBlue(): ')
        $stringBuffer.appendint_1($this.getMinGreen_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
        $stringBuffer.append_1('getMaxBlue(): ')
        $stringBuffer.appendint_1($this.getMaxBlue_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


