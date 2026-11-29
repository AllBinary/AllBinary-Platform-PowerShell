# Generated Code Do Not Modify
# package org.apache.commons.fileupload

class FileItemUtil : JObject {
    [object] $logUtil = $null
    [object] $DEFAULT_CHARSET = $null
    static [object] $instance = $null

    static FileItemUtil() {
        [FileItemUtil]::instance = [FileItemUtil]::new().jinit_FileItemUtil_0()
    }

    [void] initFields_FileItemUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.DEFAULT_CHARSET = 'ISO-8859-1'
    }

    [object] jinit_FileItemUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileItemUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [FileItemUtil]::instance
        return $null
    }
    [object] getString_1([array]$byteArray) {
        return [JString]::newString_2($byteArray, $this.DEFAULT_CHARSET)
        return $null
    }
    [object] getString_1([object]$fileItem) {
        return [JString]::newString_2($this.getBytes_1($fileItem), $this.DEFAULT_CHARSET)
        return $null
    }
    [object] getBytes_1($fileItem) {
        $streamUtil = [StreamUtil]::getInstance_0()
        $inputStream = $null
        $outputStream = $null
        try {
            $inputStream = $fileItem.openStream_0()
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            if ($fileItem.isFormField_0()) {
                $this.logUtil.putF_3(('FileItemStream FieldName: ' + [JR]::str($fileItem.getFieldName_0())), $this, 'write()')
            } else {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Uploaded File FieldName: ')
                $stringBuffer.append_1($fileItem.getFieldName_0())
                $stringBuffer.append_1(' name = ')
                $stringBuffer.append_1($fileItem.getName_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'write()')
            }
            $outputStream = $streamUtil.get_3($inputStream, $outputStream, [sbyte[]]::new(16384))
            return $outputStream.toByteArray_0()
        } finally {
            $streamUtil.close_1($outputStream)
            $streamUtil.close_1($inputStream)
        }
        return $null
    }
    [void] write_2($fileItem, $file) {
        $fileItem.write_1([AbFileNativeUtil]::get_1($file))
    }
}


