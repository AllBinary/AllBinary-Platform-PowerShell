# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class ComparisonImageInputOutput : JObject {
    static [string] $jinterfaces = ' ImageIOInterface '
    [object] $logUtil = $null
    static [object] $ROOT_NAME = '_Changed_'

    [void] initFields_ComparisonImageInputOutput() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ComparisonImageInputOutput_0() {
        $this.jinit_JObject_0()
        $this.initFields_ComparisonImageInputOutput()
        return $this
    }
    [void] save_1($frame) {
        $commonStrings = [CommonStrings]::getInstance_0()
        if (($frame -gt 0)) {
            $imageComparisonResultFrameCacheable = ([ImageComparisonResultCacheSingleton]::getInstance_0()).get_1($frame)
            if ((-not [JR]::isNull($imageComparisonResultFrameCacheable))) {
                $imageComparisonResult = $imageComparisonResultFrameCacheable.getImageComparisonResult_0()
                $this.save_2($imageComparisonResult, $imageComparisonResultFrameCacheable.getFrame_0())
            } else {
                $this.logUtil.putF_3(('Comparison Results Not Available for Output: ' + [JR]::str($frame)), $this, $commonStrings.SAVE)
            }
        } else {
            $this.logUtil.putF_3(('No Comparison Results: for first frame: ' + [JR]::str($frame)), $this, $commonStrings.SAVE)
        }
    }
    [void] save_2($imageComparisonResult, $frame) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $filePathStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer.append_1([ImageOutputData]::SAVE_PATH)
        $filePathStringBuffer.append_1([LongUtil]::fillIn_1($frame.toString_0()))
        $filePathStringBuffer.append_1([ComparisonImageInputOutput]::ROOT_NAME)
        $filePathStringBuffer1 = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer1.append_1($filePathStringBuffer.toString_0())
        $filePathStringBuffer1.append_1('_1')
        $filePathStringBuffer1.append_1([MediaDataFactory]::getInstance_0().JPG.getExtension_0())
        $filePath1 = $filePathStringBuffer1.toString_0()
        $filePathStringBuffer2 = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer2.append_1($filePathStringBuffer.toString_0())
        $filePathStringBuffer2.append_1('_2')
        $filePathStringBuffer2.append_1([MediaDataFactory]::getInstance_0().JPG.getExtension_0())
        $filePath2 = $filePathStringBuffer2.toString_0()
        $bufferedImageCacheables = [ChangedPixelsUtil]::generateBufferedImageChacheables_1($imageComparisonResult)
        $this.logUtil.putF_3(('Comparison Image File Path 1: ' + $filePath1), $this, $commonStrings.SAVE)
        $this.logUtil.putF_3(('Comparison Image File Path 2: ' + $filePath2), $this, $commonStrings.SAVE)
        $bufferedImageArray = [object[]]::new(2)
        $bufferedImageArray[0] = $bufferedImageCacheables[0].getBufferedImage_0()
        $bufferedImageArray[1] = $bufferedImageCacheables[1].getBufferedImage_0()
        $imagePersistanceUtil = [ImagePersistanceUtil]::getInstance_0()
        $imagePersistanceUtil.saveWithImageIO_2($filePath1, $bufferedImageArray[0])
        $imagePersistanceUtil.saveWithImageIO_2($filePath2, $bufferedImageArray[1])
    }
}


