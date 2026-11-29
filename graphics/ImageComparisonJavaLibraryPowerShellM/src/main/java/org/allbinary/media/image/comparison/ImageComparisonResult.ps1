# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class ImageComparisonResult : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $bufferedImages = $null
    [object] $name = $null
    [object] $isSameHeight = $false
    [object] $isSameWidth = $false
    [object] $imageHeight = 0
    [object] $imageWidth = 0
    [object] $nonMatchingPixelVector = $null
    [object] $frameOne = $null
    [object] $frameTwo = $null
    [object] $pixelsThatMatch = 0
    [object] $pixelsIgnored = 0
    [object] $tolerance = 0
    [object] $matchingPercent = 0.0

    [void] initFields_ImageComparisonResult() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.bufferedImages = [object[]]::new(2)
        $this.matchingPercent = [JR]::f32([JR]::i32(-1))
    }
    [object] jinit_ImageComparisonResult_6($name_l, $bufferedImage, $bufferedImage2, $frameOne_l, $frameTwo_l, $tolerance_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageComparisonResult()
        $this.name = $name_l
        $this.nonMatchingPixelVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.bufferedImages[0] = $bufferedImage
        $this.bufferedImages[1] = $bufferedImage2
        $this.frameOne = $frameOne_l
        $this.frameTwo = $frameTwo_l
        $this.setTolerance_1(0)
        $imageHeight_l = $bufferedImage.getHeight_0()
        $imageWidth_l = $bufferedImage.getWidth_0()
        if (($bufferedImage.getHeight_0() -ne $bufferedImage2.getHeight_0())) {
            $this.isSameHeight = $false
            if (($imageHeight_l -gt $bufferedImage2.getHeight_0())) {
                $imageHeight_l = $bufferedImage2.getHeight_0()
            }
        } else {
            $this.isSameHeight = $true
        }
        if (($bufferedImage.getWidth_0() -ne $bufferedImage2.getWidth_0())) {
            $this.isSameWidth = $false
            if (($imageWidth_l -gt $bufferedImage2.getWidth_0())) {
                $imageWidth_l = $bufferedImage2.getWidth_0()
            }
        } else {
            $this.isSameWidth = $true
        }
        $this.imageWidth = $imageWidth_l
        $this.imageHeight = $imageHeight_l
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
        return [StringMaker]::new().jinit_StringMaker_0().append_1('ImageComparisonInfo: ').append_1($this.name).append_1(' Number Of Matching Pixels: ').appendint_1($this.pixelsThatMatch).append_1("`nNumber Of Non-Matching Pixels: ").appendint_1($this.getNonMatchingPixelVector_0().size_0()).append_1("`nNumber Of Pixels Ignored: ").appendint_1($this.pixelsIgnored).append_1("`nMatching Percentage: ").appendfloat_1($this.getMatchingPercent_0()).toString_0()
        return $null
    }
    [object] getBufferedImages_0() {
        return $this.bufferedImages
        return $null
    }
    [object] getTolerance_0() {
        return $this.tolerance
        return $null
    }
    [void] setTolerance_1($tolerance_l) {
        $this.tolerance = $tolerance_l
    }
    [object] getFrameOne_0() {
        return $this.frameOne
        return $null
    }
    [object] getFrameTwo_0() {
        return $this.frameTwo
        return $null
    }
}


