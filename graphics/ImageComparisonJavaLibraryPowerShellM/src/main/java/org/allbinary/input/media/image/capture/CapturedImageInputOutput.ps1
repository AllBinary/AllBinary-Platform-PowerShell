# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture

class CapturedImageInputOutput : JObject {
    static [string] $jinterfaces = ' ImageIOInterface '
    [object] $logUtil = $null

    [void] initFields_CapturedImageInputOutput() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_CapturedImageInputOutput_0() {
        $this.jinit_JObject_0()
        $this.initFields_CapturedImageInputOutput()
        return $this
    }
    [void] save_1($frame) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $capturedBufferedImageCacheable = (([CapturedBufferedImagesCacheSingleton]::getInstance_0()).get_1($frame))
        $this.logUtil.putF_3((('Saving: ' + $capturedBufferedImageCacheable.toString_0())), $this, $commonStrings.SAVE)
        $this.save_2($capturedBufferedImageCacheable.getBufferedImage_0(), $frame)
    }
    [void] save_2($bufferedImage, $frame) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $imageUtil = [ImageUtil]::getInstance_0()
        $filePathStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $filePathStringBuffer.append_1([ImageOutputData]::SAVE_PATH)
        $filePathStringBuffer.append_1([LongUtil]::fillIn_1($frame.toString_0()))
        $filePathStringBuffer.append_1([MediaDataFactory]::getInstance_0().JPG.getExtension_0())
        $filePath = $filePathStringBuffer.toString_0()
        $this.logUtil.putF_3(((('Image File Path: ' + $filePath) + $imageUtil.toString_1($bufferedImage))), $this, $commonStrings.SAVE)
        $imagePersistanceUtil = [ImagePersistanceUtil]::getInstance_0()
        $imagePersistanceUtil.saveWithImageIO_2($filePath, $bufferedImage)
    }
}


