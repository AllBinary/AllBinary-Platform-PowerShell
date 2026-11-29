# Generated Code Do Not Modify
# package org.allbinary.media.image.search

class ImageComparisonSearch : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $isSameHeight = $false
    [object] $isSameWidth = $false
    [object] $pixelsThatMatch = 0
    [object] $pixelsIgnored = 0
    [object] $imageHeight = 0
    [object] $imageWidth = 0
    [object] $tolerance = 0
    [object] $nonMatchingPixelVector = $null
    [object] $bufferedImages = $null
    [object] $matchingPercent = 0.0

    [void] initFields_ImageComparisonSearch() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.matchingPercent = [JR]::f32([JR]::i32(-1))
    }
    [object] jinit_ImageComparisonSearch_3($bufferedImage, $bufferedImage2, $tolerance_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageComparisonSearch()
        $this.nonMatchingPixelVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.setBufferedImages_1([object[]]::new(2))
        $this.getBufferedImages_0()[0] = $bufferedImage
        $this.getBufferedImages_0()[1] = $bufferedImage2
        $this.imageHeight = $bufferedImage.getHeight_0()
        $this.imageWidth = $bufferedImage.getWidth_0()
        if (($bufferedImage.getHeight_0() -ne $bufferedImage2.getHeight_0())) {
            $this.isSameHeight = $false
            if (($this.imageHeight -gt $bufferedImage2.getHeight_0())) {
                $this.imageHeight = $bufferedImage2.getHeight_0()
            }
        } else {
            $this.isSameHeight = $true
        }
        if (($bufferedImage.getWidth_0() -ne $bufferedImage2.getWidth_0())) {
            $this.isSameWidth = $false
            if (($this.imageWidth -gt $bufferedImage2.getWidth_0())) {
                $this.imageWidth = $bufferedImage2.getWidth_0()
            }
        } else {
            $this.isSameWidth = $true
        }
        if (((-not $this.isSameWidth) -or (-not $this.isSameHeight))) {
            $imageUtil = [ImageUtil]::getInstance_0()
            $this.logUtil.putF_3('Images were not the same size? Most likely a resolution change.', $this, $this.commonStrings.CONSTRUCTOR)
            $this.logUtil.putF_3(('1: ' + $imageUtil.toString_1($bufferedImage)), $this, $this.commonStrings.CONSTRUCTOR)
            $this.logUtil.putF_3(('2: ' + $imageUtil.toString_1($bufferedImage2)), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] getMatchingPercent_0() {
        if (($this.matchingPercent -eq [JR]::f32([JR]::i32(-1)))) {
            $this.matchingPercent = [JR]::f32([JR]::f32($this.pixelsThatMatch) / [JR]::f32(([JR]::imul($this.imageWidth, $this.imageHeight))))
        }
        return $this.matchingPercent
        return $null
    }
    [void] add_1($pixel) {
        $this.nonMatchingPixelVector.add_1($pixel)
    }
    [object] getNonMatchingPixelVector_0() {
        return $this.nonMatchingPixelVector
        return $null
    }
    [object] toString_0() {
        return (((((((('ImageComparisonInfo: ' + ' Number Of Matching Pixels: ') + [JR]::str($this.pixelsThatMatch)) + "`nNumber Of Non-Matching Pixels: ") + [JR]::str($this.getNonMatchingPixelVector_0().size_0())) + "`nNumber Of Pixels Ignored: ") + [JR]::str($this.pixelsIgnored)) + "`nMatching Percentage: ") + [JR]::floatString($this.getMatchingPercent_0()))
        return $null
    }
    [object] getBufferedImages_0() {
        return $this.bufferedImages
        return $null
    }
    [void] setBufferedImages_1($bufferedImages_l) {
        $this.bufferedImages = $bufferedImages_l
    }
    [object] getTolerance_0() {
        return $this.tolerance
        return $null
    }
    [void] setTolerance_1($tolerance_l) {
        $this.tolerance = $tolerance_l
    }
}


