# Generated Code Do Not Modify
# package views.admin.inventory

class InventoryUploadMediaUtil : JObject {
    [object] $logUtil = $null
    [object] $mediaUtil = $null
    [object] $LARGEWIDTH = 0
    [object] $LARGEHEIGHT = 0
    [object] $MEDIUMWIDTH = 0
    [object] $MEDIUMHEIGHT = 0
    [object] $SMALLWIDTH = 0
    [object] $SMALLHEIGHT = 0
    [object] $SMALL = $null
    [object] $MEDIUM = $null
    [object] $LARGE = $null
    [object] $storeFrontInterface = $null
    [object] $itemInterface = $null

    [void] initFields_InventoryUploadMediaUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.mediaUtil = [MediaUtil]::getInstance_0()
        $this.LARGEWIDTH = 1024
        $this.LARGEHEIGHT = 1024
        $this.MEDIUMWIDTH = 256
        $this.MEDIUMHEIGHT = 256
        $this.SMALLWIDTH = 128
        $this.SMALLHEIGHT = 128
        $this.SMALL = 'Small'
        $this.MEDIUM = 'Medium'
        $this.LARGE = 'Large'
    }
    [object] jinit_InventoryUploadMediaUtil_2($storeFrontInterface_l, $itemInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_InventoryUploadMediaUtil()
        $this.storeFrontInterface = $storeFrontInterface_l
        $this.itemInterface = $itemInterface_l
        return $this
    }
    [object] saveFiles_3($byteArray, $fileName, $mediaData) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3(('Start FileName: ' + $fileName), $this, 'saveFiles()')
        }
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($fileName)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Image File Name Was Null'))
        }
        $fileUtil = [FileUtil]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1([URLGLOBALS]::getWebappPath_0())
        $stringBuffer.append_1($this.storeFrontInterface.getCurrentHostNamePath_0())
        $stringBuffer.append_1($this.itemInterface.getCategory_0())
        $fullPath = $stringBuffer.toString_0()
        $imageDirectoryFile = [AbFile]::createAbFile_1($fullPath)
        if ((-not $imageDirectoryFile.isDirectory_0())) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Unable to save file to non existant directory'))
        }
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($fullPath)
        $stringBuffer.append_1($fileName)
        $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
        $stringBuffer.append_1($mediaData.getName_0())
        $originalImageFile = [AbFile]::createAbFile_1($stringBuffer.toString_0())
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $this.logUtil.putF_3(('Saving Original Image: ' + [JR]::str($originalImageFile)), $this, 'saveFiles()')
        }
        $originalImageFile.createNewFile_0()
        $fileUtil.write_2([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($byteArray), $originalImageFile)
        $uploadMedia = [UploadMediaSingleton]::getInstance_0()
        $isMediaSupported = ($uploadMedia.isWriterSupported_1($mediaData.getName_0()) -or $uploadMedia.isReaderSupported_1($mediaData.getName_0()))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1('Is Image Type: ')
            $stringBuffer.append_1($mediaData.getName_0())
            $stringBuffer.append_1(' supported: ')
            $stringBuffer.appendboolean_1($isMediaSupported)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'saveFiles()')
        }
        $defaultMediaData = [MediaData]::getDefault_0()
        $this.setFileNames_1($fileName)
        if ($isMediaSupported) {
            $isMediaResizable = $uploadMedia.isWriterMedia_2($mediaData.getName_0(), [MediaTypeData]::getInstance_0().RESIZABLE_MEDIA)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1('Is ')
                $stringBuffer.append_1($mediaData.toString_0())
                $stringBuffer.append_1(' Image Resize Supported:')
                $stringBuffer.appendboolean_1($uploadMedia.isSupported_1($mediaData.getName_0()))
                $stringBuffer.append_1(' WriterMedia: ')
                $stringBuffer.appendboolean_1($isMediaResizable)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'saveFiles()')
            }
            if ($isMediaResizable) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                    $this.logUtil.putF_3(('Saving Small Image: ' + $this.itemInterface.getSmallImage_0()), $this, 'saveFiles()')
                }
                $this.mediaUtil.saveImageFile_6($originalImageFile, $this.itemInterface.getSmallImage_0(), $fullPath, $mediaData, $this.SMALLWIDTH, $this.SMALLHEIGHT)
                $this.mediaUtil.saveImageFile_6($originalImageFile, $this.itemInterface.getMediumImage_0(), $fullPath, $mediaData, $this.MEDIUMWIDTH, $this.MEDIUMHEIGHT)
                $this.mediaUtil.saveImageFile_6($originalImageFile, $this.itemInterface.getLargeImage_0(), $fullPath, $mediaData, $this.LARGEWIDTH, $this.LARGEHEIGHT)
            } else {
                $isConvertable = $mediaData.isConvertableTo_1($defaultMediaData)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1('Converting: ')
                    $stringBuffer.append_1($defaultMediaData.getName_0())
                    $stringBuffer.append_1(' into ')
                    $stringBuffer.append_1($mediaData.getName_0())
                    $stringBuffer.append_1(' if Convertable is it: ')
                    $stringBuffer.appendboolean_1($isConvertable)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'saveFiles()')
                }
                if ($isConvertable) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
                        $this.logUtil.putF_3(('Saving Small Image: ' + $this.itemInterface.getSmallImage_0()), $this, 'saveFiles()')
                    }
                    $this.mediaUtil.saveImageFile_6($originalImageFile, $this.itemInterface.getSmallImage_0(), $fullPath, $defaultMediaData, $this.SMALLWIDTH, $this.SMALLHEIGHT)
                    $this.mediaUtil.saveImageFile_6($originalImageFile, $this.itemInterface.getMediumImage_0(), $fullPath, $defaultMediaData, $this.MEDIUMWIDTH, $this.MEDIUMHEIGHT)
                    $this.mediaUtil.saveImageFile_6($originalImageFile, $this.itemInterface.getLargeImage_0(), $fullPath, $defaultMediaData, $this.LARGEWIDTH, $this.LARGEHEIGHT)
                } else {
                    $smallImageFile = [AbFile]::createAbFile_1($this.itemInterface.getSmallImage_0())
                    $smallImageFile.createNewFile_0()
                    $fileUtil.write_2([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($byteArray), $smallImageFile)
                    $mediumImageFile = [AbFile]::createAbFile_1($this.itemInterface.getMediumImage_0())
                    $smallImageFile.createNewFile_0()
                    $fileUtil.write_2([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($byteArray), $mediumImageFile)
                    $largeImageFile = [AbFile]::createAbFile_1($this.itemInterface.getSmallImage_0())
                    $largeImageFile.createNewFile_0()
                    $fileUtil.write_2([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($byteArray), $largeImageFile)
                }
            }
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().CATEGORY)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3($commonStrings.END, $this, 'saveFiles()')
        }
        return $this.itemInterface
        return $null
    }
    [void] setFileNames_1($fileName) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.itemInterface.getId_0())
        $stringBuffer.append_1([AbPathData]::getInstance_0().EXTENSION_SEP)
        $stringBuffer.append_1([MediaData]::getDefault_0().getName_0())
        $END = $stringBuffer.toString_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($fileName)
        $stringBuffer.append_1($this.SMALL)
        $stringBuffer.append_1($END)
        $newImageFileName = $stringBuffer.toString_0()
        $this.itemInterface.setSmallImage_1($newImageFileName)
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($fileName)
        $stringBuffer.append_1($this.MEDIUM)
        $stringBuffer.append_1($END)
        $newImageFileName = $stringBuffer.toString_0()
        $this.itemInterface.setMediumImage_1($newImageFileName)
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1($fileName)
        $stringBuffer.append_1($this.LARGE)
        $stringBuffer.append_1($END)
        $newImageFileName = $stringBuffer.toString_0()
        $this.itemInterface.setLargeImage_1($newImageFileName)
    }
}


