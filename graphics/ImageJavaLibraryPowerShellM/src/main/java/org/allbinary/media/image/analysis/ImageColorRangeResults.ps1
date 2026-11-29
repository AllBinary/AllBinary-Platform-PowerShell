# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis

class ImageColorRangeResults : JObject {
    [object] $colorRangeInterface = $null
    [object] $matchingPixelsChecked = 0L
    [object] $totalPixelsChecked = 0L

    [void] initFields_ImageColorRangeResults() {
    }
    [object] jinit_ImageColorRangeResults_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageColorRangeResults()
        $this.setColorRangeInterface_1([ColorRange]::new().jinit_ColorRange_0())
        return $this
    }
    [object] getColorRangeInterface_0() {
        return $this.colorRangeInterface
        return $null
    }
    [void] setColorRangeInterface_1($colorRangeInterface_l) {
        $this.colorRangeInterface = $colorRangeInterface_l
    }
    [object] getMatchingPixelsChecked_0() {
        return $this.matchingPixelsChecked
        return $null
    }
    [void] setMatchingPixelsChecked_1($matchingPixelsChecked_l) {
        $this.matchingPixelsChecked = $matchingPixelsChecked_l
    }
    [void] addMatchingPixelsChecked_0() {
        $this.matchingPixelsChecked++
    }
    [object] getTotalPixelsChecked_0() {
        return $this.totalPixelsChecked
        return $null
    }
    [void] addTotalPixelsChecked_0() {
        $this.totalPixelsChecked++
    }
    [void] setTotalPixelsChecked_1($totalPixelsChecked_l) {
        $this.totalPixelsChecked = $totalPixelsChecked_l
    }
    [object] getPercent_0() {
        return ([JR]::f32([JR]::f32($this.getMatchingPixelsChecked_0()) / [JR]::f32($this.getTotalPixelsChecked_0())))
        return $null
    }
}


