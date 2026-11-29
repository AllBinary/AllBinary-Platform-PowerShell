# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class ChangedPixelsUtil : JObject {
    static [object] $START_X = 0
    static [object] $START_Y = 0
    static [object] $OFFSET = 0
    static [object] $SCAN_SIZE = 0
    static [object] $CLEAR_INT_ARRAY = $null

    static ChangedPixelsUtil() {
        [ChangedPixelsUtil]::CLEAR_INT_ARRAY = [int[]]::new([JR]::imul(1800, 1600))
    }

    [void] initFields_ChangedPixelsUtil() {
    }
    [object] jinit_ChangedPixelsUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ChangedPixelsUtil()
        return $this
    }
    static [object] generateBufferedImageChacheables_1($imageComparisonInfo) {
        $bufferedImageCacheables = $null
        $originalBufferedImage = $imageComparisonInfo.getBufferedImages_0()[0]
        $bufferedImageCacheables = [object[]]::new(2)
        $bufferedImageInfo = [BufferedImageInfoFactory]::getInstance_3($imageComparisonInfo.imageWidth, $imageComparisonInfo.imageHeight, $originalBufferedImage.getType_0())
        $poolInterface = [BufferedImagePoolSingleton]::getInstance_0()
        $index = 0
        for (; ($index -lt $bufferedImageCacheables.Length); $index++) {
            $bufferedImageCacheable = $poolInterface.remove_1($bufferedImageInfo)
            $bufferedImageCacheables[$index] = $bufferedImageCacheable
            $bufferedImageCacheables[$index].getBufferedImage_0().setRGB_7([ChangedPixelsUtil]::START_X, [ChangedPixelsUtil]::START_Y, $bufferedImageInfo.getWidth_0(), $bufferedImageInfo.getHeight_0(), [ChangedPixelsUtil]::CLEAR_INT_ARRAY, [ChangedPixelsUtil]::OFFSET, [ChangedPixelsUtil]::SCAN_SIZE)
        }
        $vector = $imageComparisonInfo.getNonMatchingPixelVector_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $pixelDelta = $vector.get_1($index)
            if (([JR]::isNull($pixelDelta.getColorDelta_0()))) {
                [JSystem]::out.print_1('ColorDelta')
                [JSystem]::exit_1(0)
            }
            $bufferedImageCacheables[0].getBufferedImage_0().setRGB_3($pixelDelta.getPoint_0().getX_0(), $pixelDelta.getPoint_0().getY_0(), $pixelDelta.getColorDelta_0().getRgb1_0())
            $bufferedImageCacheables[1].getBufferedImage_0().setRGB_3($pixelDelta.getPoint_0().getX_0(), $pixelDelta.getPoint_0().getY_0(), $pixelDelta.getColorDelta_0().getRgb2_0())
        }
        return $bufferedImageCacheables
        return $null
    }
}


