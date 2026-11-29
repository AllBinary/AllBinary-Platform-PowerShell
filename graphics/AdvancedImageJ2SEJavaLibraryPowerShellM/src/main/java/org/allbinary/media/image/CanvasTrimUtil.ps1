# Generated Code Do Not Modify
# package org.allbinary.media.image

class CanvasTrimUtil : JObject {
    [object] $logUtil = $null
    [object] $stringUtil = $null
    static [object] $instance = $null

    static CanvasTrimUtil() {
        [CanvasTrimUtil]::instance = [CanvasTrimUtil]::new().jinit_CanvasTrimUtil_0()
    }

    [void] initFields_CanvasTrimUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
    }

    [object] jinit_CanvasTrimUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CanvasTrimUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [CanvasTrimUtil]::instance
        return $null
    }
    [void] process_6($imageProcessorInput, $cutCanvasFromLeftReduction, $cutCanvasFromTopReduction, $cutCanvasFromRightReduction, $cutCanvasFromBottomReduction, $visitor) {
        $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
        $subBufferedImageArray = [object[]]::new($bufferedImageArray.Length)
        $size = $bufferedImageArray.Length
        $bufferedImage = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $bufferedImage = $bufferedImageArray[$index]
            $subBufferedImageArray[$index] = $bufferedImage.getSubimage_4($cutCanvasFromLeftReduction, $cutCanvasFromTopReduction, (($bufferedImage.getWidth_0() - $cutCanvasFromLeftReduction) - $cutCanvasFromRightReduction), (($bufferedImage.getHeight_0() - $cutCanvasFromTopReduction) - $cutCanvasFromBottomReduction))
            $visitor.visit_3($subBufferedImageArray[$index], $this.stringUtil.EMPTY_STRING, $index)
        }
    }
}


