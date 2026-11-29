# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis

class ImageColorResults : JObject {
    [object] $colorRange = $null
    [object] $colorAverage = $null

    [void] initFields_ImageColorResults() {
    }
    [object] jinit_ImageColorResults_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageColorResults()
        $this.setColorRange_1([ColorRange]::new().jinit_ColorRange_0())
        $this.getColorRange_0().setMaxRed_1([JR]::i32(-1))
        $this.getColorRange_0().setMaxGreen_1([JR]::i32(-1))
        $this.getColorRange_0().setMaxBlue_1([JR]::i32(-1))
        $this.getColorRange_0().setMinRed_1(256)
        $this.getColorRange_0().setMinGreen_1(256)
        $this.getColorRange_0().setMinBlue_1(256)
        $this.setColorAverage_1([ColorAverage]::new().jinit_ColorAverage_0())
        return $this
    }
    [object] getColorRange_0() {
        return $this.colorRange
        return $null
    }
    [void] setColorRange_1($colorRange_l) {
        $this.colorRange = $colorRange_l
    }
    [object] getColorAverage_0() {
        return $this.colorAverage
        return $null
    }
    [void] setColorAverage_1($colorAverage_l) {
        $this.colorAverage = $colorAverage_l
    }
}


