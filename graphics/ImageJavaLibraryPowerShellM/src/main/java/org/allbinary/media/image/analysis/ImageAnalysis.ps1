# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis

class ImageAnalysis : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static ImageAnalysis() {
        [ImageAnalysis]::instance = [ImageAnalysis]::new().jinit_ImageAnalysis_0()
    }

    [void] initFields_ImageAnalysis() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ImageAnalysis]::instance
        return $null
    }
    [object] jinit_ImageAnalysis_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageAnalysis()
        return $this
    }
    [object] process_2([array]$bufferedImageArray, [object]$colorRangeInterface) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START + $colorRangeInterface.toString_0()), $this, $commonStrings.PROCESS)
        $imageAnalysisResultsArray = [object[]]::new($bufferedImageArray.Length)
        $index = 0
        for (; ($index -lt $bufferedImageArray.Length); $index++) {
            $imageAnalysisResultsArray[$index] = [ImageAnalysis]::process_2($bufferedImageArray[$index], $colorRangeInterface)
        }
        return $imageAnalysisResultsArray
        return $null
    }
    static [object] process_2([object]$bufferedImage, [object]$colorRangeInterface) {
        $imageAnalysisResults = [ImageAnalysisResults]::new().jinit_ImageAnalysisResults_0()
        $redTotal = 0L
        $greenTotal = 0L
        $blueTotal = 0L
        $indexY = 0
        for (; ($indexY -lt $bufferedImage.getHeight_0()); $indexY++) {
            $indexX = 0
            for (; ($indexX -lt $bufferedImage.getWidth_0()); $indexX++) {
                $keyInteger = [JInteger]::valueOf_1($bufferedImage.getRGB_2($indexX, $indexY))
                $colorCacheable = [ColorCacheFactory]::getInstance_0().get_1($keyInteger)
                $color = $colorCacheable.getColor_0()
                [ImageAnalysis]::processColorRangeResults_3($imageAnalysisResults, $colorRangeInterface, $color)
                [ImageAnalysis]::processImageColorResults_3($imageAnalysisResults.getImageColorResults_0(), $colorRangeInterface, $color)
                $redTotal = [JR]::i64($redTotal + [long]($color.getRed_0()))
                $greenTotal = [JR]::i64($greenTotal + [long]($color.getGreen_0()))
                $blueTotal = [JR]::i64($blueTotal + [long]($color.getBlue_0()))
            }
        }
        $totalPixels = $imageAnalysisResults.getImageColorRangeResults_0().getTotalPixelsChecked_0()
        $colorAverage = $imageAnalysisResults.getImageColorResults_0().getColorAverage_0()
        $colorAverage.setAvgRed_1([JR]::f32([JR]::f32($redTotal) / [JR]::f32($totalPixels)))
        $colorAverage.setAvgGreen_1([JR]::f32([JR]::f32($greenTotal) / [JR]::f32($totalPixels)))
        $colorAverage.setAvgBlue_1([JR]::f32([JR]::f32($blueTotal) / [JR]::f32($totalPixels)))
        return $imageAnalysisResults
        return $null
    }
    static [void] processColorRangeResults_3($imageAnalysisResults, $colorRangeInterface, $color) {
        if ($colorRangeInterface.isInRange_1($color)) {
            $imageAnalysisResults.getImageColorRangeResults_0().addMatchingPixelsChecked_0()
        } else {
        }
        $imageAnalysisResults.getImageColorRangeResults_0().addTotalPixelsChecked_0()
    }
    static [void] processImageColorResults_3($imageColorResults, $colorRangeInterface, $color) {
        if (($color.getRed_0() -lt $imageColorResults.getColorRange_0().getMinRed_0())) {
            $imageColorResults.getColorRange_0().setMinRed_1($color.getRed_0())
        }
        if (($color.getGreen_0() -lt $imageColorResults.getColorRange_0().getMinGreen_0())) {
            $imageColorResults.getColorRange_0().setMinGreen_1($color.getGreen_0())
        }
        if (($color.getBlue_0() -lt $imageColorResults.getColorRange_0().getMinBlue_0())) {
            $imageColorResults.getColorRange_0().setMinBlue_1($color.getBlue_0())
        }
        if (($color.getRed_0() -gt $imageColorResults.getColorRange_0().getMaxRed_0())) {
            $imageColorResults.getColorRange_0().setMaxRed_1($color.getRed_0())
        }
        if (($color.getGreen_0() -gt $imageColorResults.getColorRange_0().getMaxGreen_0())) {
            $imageColorResults.getColorRange_0().setMaxGreen_1($color.getGreen_0())
        }
        if (($color.getBlue_0() -gt $imageColorResults.getColorRange_0().getMaxBlue_0())) {
            $imageColorResults.getColorRange_0().setMaxBlue_1($color.getBlue_0())
        }
    }
}


