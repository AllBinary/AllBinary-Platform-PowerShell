# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class MotionRectanglesImageInputOutput : JObject {
    static [string] $jinterfaces = ' ImageIOInterface '
    [object] $logUtil = $null
    [object] $NUMBER_OF_IMAGES = 0

    [void] initFields_MotionRectanglesImageInputOutput() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.NUMBER_OF_IMAGES = 1
    }
    [object] jinit_MotionRectanglesImageInputOutput_0() {
        $this.jinit_JObject_0()
        $this.initFields_MotionRectanglesImageInputOutput()
        return $this
    }
    [void] save_1($frame) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $motionRectanglesResultsFrameCacheable = ([AllMotionRectanglesResultsCacheSingleton]::getInstance_0()).get_1($frame)
        if ((-not [JR]::isNull($motionRectanglesResultsFrameCacheable))) {
            $motionRectangles = $motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
            $this.save_2($motionRectangles, $frame)
            $motionRectanglesResultsFrameCacheable = ([ConsolidatedMotionRectanglesResultsCacheSingleton]::getInstance_0()).get_1($frame)
            $motionRectangles = $motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
            $this.save_2($motionRectangles, $frame)
            $motionRectanglesResultsFrameCacheable = ([ConstrainedMotionRectanglesResultsCacheSingleton]::getInstance_0()).get_1($frame)
            $motionRectangles = $motionRectanglesResultsFrameCacheable.getMotionRectangles_0()
            $this.save_2($motionRectangles, $frame)
        } else {
            $this.logUtil.putF_3(('No Motion Rectangle Results for Frame: ' + [JR]::str($frame)), $this, $commonStrings.SAVE)
        }
    }
    [void] save_2($motionRectangles, $frame) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $filePathStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer.append_1([ImageOutputData]::SAVE_PATH)
        $filePathStringBuffer.append_1([LongUtil]::fillIn_1($frame.toString_0()))
        $filePathStringBuffer.append_1('_')
        $filePathStringBuffer.append_1($motionRectangles.getName_0())
        $filePathStringBuffer1 = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer1.append_1($filePathStringBuffer.toString_0())
        $filePathStringBuffer1.append_1('_1')
        $filePathStringBuffer1.append_1([MediaDataFactory]::getInstance_0().JPG.getExtension_0())
        $filePathStringBuffer2 = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer2.append_1($filePathStringBuffer.toString_0())
        $filePathStringBuffer2.append_1('_2')
        $filePathStringBuffer2.append_1([MediaDataFactory]::getInstance_0().JPG.getExtension_0())
        $filePathStringBuffer3 = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer3.append_1($filePathStringBuffer.toString_0())
        $filePathStringBuffer3.append_1([MediaDataFactory]::getInstance_0().JPG.getExtension_0())
        $this.logUtil.putF_3(('Motion Image File Path 1: ' + $filePathStringBuffer1.toString_0()), $this, $commonStrings.SAVE)
        $this.logUtil.putF_3(('Motion Image File Path 2: ' + $filePathStringBuffer2.toString_0()), $this, $commonStrings.SAVE)
        $this.logUtil.putF_3(('Motion Image File Path 2: ' + $filePathStringBuffer3.toString_0()), $this, $commonStrings.SAVE)
        $bufferedImageCacheables = [object[]]::new($this.NUMBER_OF_IMAGES)
        $imageComparisonInfo = $motionRectangles.getImageComparisonResult_0()
        $originalBufferedImage = $imageComparisonInfo.getBufferedImages_0()[0]
        $bufferedImageInfo = [BufferedImageInfoFactory]::getInstance_3($imageComparisonInfo.imageWidth, $imageComparisonInfo.imageHeight, $originalBufferedImage.getType_0())
        $poolInterface = [BufferedImagePoolSingleton]::getInstance_0()
        $index = 0
        for (; ($index -lt $this.NUMBER_OF_IMAGES); $index++) {
            $bufferedImageCacheables[$index] = $poolInterface.remove_1($bufferedImageInfo)
        }
        $bufferedImageCacheables[0].getBufferedImage_0().setData_1($imageComparisonInfo.getBufferedImages_0()[1].getData_0())
        if (($this.NUMBER_OF_IMAGES -gt 1)) {
            $bufferedImageCacheables[1].getBufferedImage_0().setData_1($imageComparisonInfo.getBufferedImages_0()[1].getData_0())
        }
        $bufferedImageGraphicsArray = $null
        $bufferedImageGraphicsArray = [object[]]::new($this.NUMBER_OF_IMAGES)
        $index = 0
        for (; ($index -lt $this.NUMBER_OF_IMAGES); $index++) {
            $bufferedImageGraphicsArray[$index] = $bufferedImageCacheables[$index].getBufferedImage_0().getGraphics_0()
        }
        $rectangelList = $motionRectangles.getVector_0()
        $size = $rectangelList.size_0()
        $index2 = 0
        for (; ($index2 -lt $size); $index2++) {
            $motionRectangle = $rectangelList.get_1($index2)
            $rectangle = $motionRectangle.getRectangle_0()
            $index = 0
            for (; ($index -lt $this.NUMBER_OF_IMAGES); $index++) {
                $bufferedImageGraphicsArray[$index].setColor_1([Color]::ORANGE)
                $bufferedImageGraphicsArray[$index].drawRect_4($rectangle.x, $rectangle.y, $rectangle.width, $rectangle.height)
            }
        }
        $imagePersistanceUtil = [ImagePersistanceUtil]::getInstance_0()
        if (($this.NUMBER_OF_IMAGES -gt 1)) {
            $imagePersistanceUtil.saveWithImageIO_2($filePathStringBuffer1.toString_0(), $bufferedImageCacheables[1].getBufferedImage_0())
        }
        $imagePersistanceUtil.saveWithImageIO_2($filePathStringBuffer2.toString_0(), $bufferedImageCacheables[0].getBufferedImage_0())
        if (($this.NUMBER_OF_IMAGES -gt 2)) {
            $imagePersistanceUtil.saveWithImageIO_2($filePathStringBuffer3.toString_0(), $bufferedImageCacheables[2].getBufferedImage_0())
        }
    }
}


