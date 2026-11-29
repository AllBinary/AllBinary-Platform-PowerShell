# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class ImageComparator : JObject {
    [object] $imageComparatorConstraintsInterface = $null

    [void] initFields_ImageComparator() {
    }
    [object] jinit_ImageComparator_1($imageComparatorConstraintsInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageComparator()
        $this.imageComparatorConstraintsInterface = $imageComparatorConstraintsInterface_l
        return $this
    }
    [void] process_2($imageComparisonInfo, $point) {
        $isCollsionWithAvoidRectangles = $this.imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles_1($point)
        if ((-not $isCollsionWithAvoidRectangles)) {
            $rgb1 = $imageComparisonInfo.getBufferedImages_0()[0].getRGB_2($point.getX_0(), $point.getY_0())
            $rgb2 = $imageComparisonInfo.getBufferedImages_0()[1].getRGB_2($point.getX_0(), $point.getY_0())
            $automaticCacheInterface = [ColorCacheFactory]::getInstance_0()
            $colorInteger = [JInteger]::valueOf_1($rgb1)
            $colorCacheable = $automaticCacheInterface.get_1($colorInteger)
            $color = $colorCacheable.getColor_0()
            $colorInteger2 = [JInteger]::valueOf_1($rgb2)
            $colorCacheable2 = $automaticCacheInterface.get_1($colorInteger)
            $color2 = $colorCacheable.getColor_0()
            if (($this.imageComparatorConstraintsInterface.isColorAllowed_3(0, $point, $color) -or $this.imageComparatorConstraintsInterface.isColorAllowed_3(1, $point, $color2))) {
                if (([JMath]::abs_1([JR]::i32($rgb1 - $rgb2)) -le $imageComparisonInfo.getTolerance_0())) {
                    $imageComparisonInfo.pixelsThatMatch++
                } else {
                    $imageComparisonInfo.add_1([PixelDeltaFactory]::getInstance_4($point.getX_0(), $point.getY_0(), $rgb1, $rgb2))
                }
            }
        } else {
            $imageComparisonInfo.pixelsIgnored++
        }
    }
    [object] compare_5($bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance) {
        return $this.compare_6($bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance, [StringUtil]::getInstance_0().EMPTY_STRING)
        return $null
    }
    [object] compare_6($bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance, $name) {
        if ((([JR]::isNull($bufferedImage1)) -or ([JR]::isNull($bufferedImage2)))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Input images must not be null.'))
        }
        $imageComparisonInfo = [ImageComparisonResult]::new().jinit_ImageComparisonResult_6($name, $bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance)
        $indexY = 0
        for (; ($indexY -lt $imageComparisonInfo.imageHeight); $indexY++) {
            $indexX = 0
            for (; ($indexX -lt $imageComparisonInfo.imageWidth); $indexX++) {
                $this.process_2($imageComparisonInfo, [PointFactory]::getInstance_0().createXY_2($indexX, $indexY))
                if (($imageComparisonInfo.getNonMatchingPixelVector_0().size_0() -gt $this.imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas_0())) {
                    break
                }
            }
        }
        return $imageComparisonInfo
        return $null
    }
}


