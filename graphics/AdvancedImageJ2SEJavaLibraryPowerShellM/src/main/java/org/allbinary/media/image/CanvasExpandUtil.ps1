# Generated Code Do Not Modify
# package org.allbinary.media.image

class CanvasExpandUtil : JObject {
    [object] $logUtil = $null
    [object] $stringUtil = $null
    static [object] $instance = $null

    static CanvasExpandUtil() {
        [CanvasExpandUtil]::instance = [CanvasExpandUtil]::new().jinit_CanvasExpandUtil_0()
    }

    [void] initFields_CanvasExpandUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
    }

    [object] jinit_CanvasExpandUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CanvasExpandUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [CanvasExpandUtil]::instance
        return $null
    }
    [void] process_4($imageProcessorInput, $increaseX, $increaseY, $visitor) {
        $imageUtil = [ImageUtil]::getInstance_0()
        $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
        $subBufferedImageArray = [object[]]::new($bufferedImageArray.Length)
        $size = $bufferedImageArray.Length
        $bufferedImage = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $bufferedImage = $bufferedImageArray[$index]
            $subBufferedImageArray[$index] = $imageUtil.createBufferedImage_4($bufferedImage, [JR]::i32($bufferedImage.getWidth_0() + $increaseX), [JR]::i32($bufferedImage.getHeight_0() + $increaseY), $false)
            $visitor.visit_3($subBufferedImageArray[$index], $this.stringUtil.EMPTY_STRING, $index)
        }
    }
}


