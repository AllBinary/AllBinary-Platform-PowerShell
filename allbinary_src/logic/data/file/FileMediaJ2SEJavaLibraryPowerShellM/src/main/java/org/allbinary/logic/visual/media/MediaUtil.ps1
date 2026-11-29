# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

class MediaUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static MediaUtil() {
        [MediaUtil]::instance = [MediaUtil]::new().jinit_MediaUtil_0()
    }

    [void] initFields_MediaUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [MediaUtil]::instance
        return $null
    }
    [object] jinit_MediaUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MediaUtil()
        return $this
    }
    [void] saveImageFile_6($originalImageFile, $newImageFileName, $category, $mediaData, $newWidth, $newHeight) {
        if ((([JR]::isNull($originalImageFile)) -or (-not $originalImageFile.isFile_0()))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Original Image File Does Not Exist.'))
        }
        $bufferedImage = [ImageIOUtil]::read_1($originalImageFile)
        if (([JR]::isNull($bufferedImage))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Unable to find ImageReader for this file.'))
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $hashMap = $this.getImageBufferPropertyHashMap_1($bufferedImage)
            $this.logUtil.putF_3(('Image Properties: ' + $hashMap.toString_0()), $this, 'saveImageFile()')
        }
        $imageFile = [AbFile]::createAbFile_1(($category + $newImageFileName))
        $imageFile.createNewFile_0()
        $imageUtil = [ImageUtil]::getInstance_0()
        $newBufferedImage = $imageUtil.createBufferedImageForSave_3($bufferedImage, $newWidth, $newHeight)
        $isWritten = [ImageIOUtil]::write_3($newBufferedImage, $mediaData.getName_0(), $imageFile)
        if ((-not $isWritten)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Unable to write.'))
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $commonLabels = [CommonLabels]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Get Path: ')
            $stringBuffer.append_1($originalImageFile.getPath_0())
            $stringBuffer.append_1("`nNewImageFileName: ")
            $stringBuffer.append_1($newImageFileName)
            $stringBuffer.append_1("`nCategory: ")
            $stringBuffer.append_1($category)
            $stringBuffer.append_1("`nSave File Type: ")
            $stringBuffer.append_1($mediaData.getName_0())
            $stringBuffer.append_1("`nNew").append_1($commonLabels.WIDTH_LABEL)
            $stringBuffer.appendint_1($newWidth)
            $stringBuffer.append_1("`nNew").append_1($commonLabels.HEIGHT_LABEL)
            $stringBuffer.appendint_1($newHeight)
            $stringBuffer.append_1("`nFile Length: ")
            $stringBuffer.appendlong_1([long]($originalImageFile.length_0()))
            $stringBuffer.append_1("`nNew File Length: ")
            $stringBuffer.appendlong_1([long]($imageFile.length_0()))
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'saveImageFile()')
        }
    }
    static [object] getImageBufferPropertyHashMap_1($bufferedImage) {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $propertyStringArray = $bufferedImage.getPropertyNames_0()
        if ((-not [JR]::isNull($propertyStringArray))) {
            $index = 0
            for (; ($index -lt $propertyStringArray.Length); $index++) {
                $propertyObject = $bufferedImage.getProperty_1($propertyStringArray[$index])
                $hashMap.put_2($propertyStringArray[$index], $propertyObject.toString_0())
            }
        }
        return $hashMap
        return $null
    }
}


