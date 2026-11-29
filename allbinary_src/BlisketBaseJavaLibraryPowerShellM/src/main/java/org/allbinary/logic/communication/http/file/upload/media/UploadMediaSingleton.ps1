# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload.media

class UploadMediaSingleton : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $readerFileTypesHashMap = $null
    [object] $writerFileTypesHashMap = $null
    static [object] $uploadMedia = $null

    [void] initFields_UploadMediaSingleton() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_UploadMediaSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_UploadMediaSingleton()
        $this.readerFileTypesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $this.writerFileTypesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap = [MediaData]::toHashMap_0()
        $set = $hashMap.keySet_0()
        $mediaDataNameArray = $set.toArray_0()
        $size = $mediaDataNameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $mediaDataName = $mediaDataNameArray[$index]
            $mediaData = $hashMap.get_1($mediaDataName)
            $this.readerFileTypesHashMap.put_2($mediaData.getName_0(), $mediaData.getType_0())
        }
        $mediaIOUtil = [MediaIOUtil]::getInstance_0()
        $RESIZABLE_MEDIA = [MediaTypeData]::getInstance_0().RESIZABLE_MEDIA
        $readerFileTypes = $mediaIOUtil.getReaderFormatNames_0()
        $index = 0
        for (; ($index -lt $readerFileTypes.Length); $index++) {
            $this.readerFileTypesHashMap.put_2($readerFileTypes[$index], $RESIZABLE_MEDIA)
        }
        $writerFileTypes = $mediaIOUtil.getWriterFormatNames_0()
        $index = 0
        for (; ($index -lt $writerFileTypes.Length); $index++) {
            $this.writerFileTypesHashMap.put_2($writerFileTypes[$index], $RESIZABLE_MEDIA)
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Supported Media Readers: ')
            $stringBuffer.append_1($this.readerFileTypesHashMap.toString_0())
            $stringBuffer.append_1(' Writers: ')
            $stringBuffer.append_1($this.writerFileTypesHashMap.toString_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::isNull([UploadMediaSingleton]::uploadMedia))) {
            [UploadMediaSingleton]::uploadMedia = [UploadMediaSingleton]::new().jinit_UploadMediaSingleton_0()
        }
        return [UploadMediaSingleton]::uploadMedia
        return $null
    }
    [object] isReaderSupported_1($mediaFileType) {
        return $this.readerFileTypesHashMap.containsKey_1($mediaFileType)
        return $null
    }
    [object] isWriterSupported_1($mediaFileType) {
        return $this.readerFileTypesHashMap.containsKey_1($mediaFileType)
        return $null
    }
    [object] isSupported_1($mediaFileType) {
        return ($this.isReaderSupported_1($mediaFileType) -and $this.isWriterSupported_1($mediaFileType))
        return $null
    }
    [object] isMedia_2($mediaFileType, $aMediaType) {
        return ($this.isReaderMedia_2($mediaFileType, $aMediaType) -and $this.isWriterMedia_2($mediaFileType, $aMediaType))
        return $null
    }
    [object] isReaderMedia_2($mediaFileType, $aMediaType) {
        return $this.isMedia_3($mediaFileType, $aMediaType, $this.readerFileTypesHashMap)
        return $null
    }
    [object] isWriterMedia_2($mediaFileType, $aMediaType) {
        return $this.isMedia_3($mediaFileType, $aMediaType, $this.writerFileTypesHashMap)
        return $null
    }
    [object] isMedia_3($mediaFileType, $aMediaType, $hashMap) {
        if ($hashMap.containsKey_1($mediaFileType)) {
            $mediaType = $hashMap.get_1($mediaFileType)
            if (($mediaType.compareTo_1($aMediaType) -eq 0)) {
                return $true
            } else {
                return $false
            }
        } else {
            return $false
        }
        return $null
    }
}


