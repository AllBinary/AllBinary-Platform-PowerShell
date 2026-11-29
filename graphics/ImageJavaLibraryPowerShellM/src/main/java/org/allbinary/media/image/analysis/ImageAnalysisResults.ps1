# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis

class ImageAnalysisResults : JObject {
    [object] $imageColorRangeResults = $null
    [object] $imageColorResults = $null
    [object] $averageAmbientLevel = 0.0

    [void] initFields_ImageAnalysisResults() {
    }
    [object] jinit_ImageAnalysisResults_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageAnalysisResults()
        $this.imageColorRangeResults = [ImageColorRangeResults]::new().jinit_ImageColorRangeResults_0()
        $this.imageColorResults = [ImageColorResults]::new().jinit_ImageColorResults_0()
        return $this
    }
    [object] getImageColorRangeResults_0() {
        return $this.imageColorRangeResults
        return $null
    }
    [void] setImageColorRangeResults_1($imageColorRangeResults_l) {
        $this.imageColorRangeResults = $imageColorRangeResults_l
    }
    [object] getAverageAmbientLevel_0() {
        return $this.averageAmbientLevel
        return $null
    }
    [void] setAverageAmbientLevel_1($averageAmbientLevel_l) {
        $this.averageAmbientLevel = $averageAmbientLevel_l
    }
    [object] getImageColorResults_0() {
        return $this.imageColorResults
        return $null
    }
    [void] setImageColorResults_1($imageColorResults_l) {
        $this.imageColorResults = $imageColorResults_l
    }
}


