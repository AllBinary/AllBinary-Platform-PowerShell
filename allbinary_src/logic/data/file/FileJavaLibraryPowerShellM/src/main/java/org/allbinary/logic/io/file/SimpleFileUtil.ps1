# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class SimpleFileUtil : JObject {
    [object] $logUtil = $null
    [object] $NULL_WRITER = $null
    [object] $NULL_READER = $null
    [object] $commonStrings = $null
    [object] $nullUtil = $null
    [object] $streamUtil = $null
    static [object] $instance = $null

    static SimpleFileUtil() {
        [SimpleFileUtil]::instance = [SimpleFileUtil]::new().jinit_SimpleFileUtil_0()
    }

    [void] initFields_SimpleFileUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.NULL_WRITER = [SimpleFileUtil]::nullWriter_0()
        $this.NULL_READER = [SimpleFileUtil]::nullReader_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.nullUtil = [NullUtil]::getInstance_0()
        $this.streamUtil = [StreamUtil]::getInstance_0()
    }

    [object] jinit_SimpleFileUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_SimpleFileUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [SimpleFileUtil]::instance
        return $null
    }
    static [object] nullOutputStream_0() {
        return [NullOutputStream]::NULL_OUTPUT_STREAM
        return $null
    }
    static [object] nullWriter_0() {
        return [NullWriter]::NULL_WRITER
        return $null
    }
    static [object] nullReader_0() {
        return [NullReader]::NULL_READER
        return $null
    }
    [object] loadFileAsList_3($inputStream, $max, $byteArray1) {
        return $this.loadFileAsListReturnLine_4($inputStream, $max, $byteArray1, 0)
        return $null
    }
    [object] loadFileAsListReturnLine_4($inputStream, $max, $byteArray1, $includeReturnLine) {
        $stringList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        if (([JR]::isNull($inputStream))) {
            return $stringList
        }
        $byteArray = $this.nullUtil.NULL_BYTE_ARRAY
        try {
            $outputStream2 = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_1($max)
            $byteArray = $this.streamUtil.getByteArray_3($inputStream, $outputStream2, $byteArray1)
            $this.streamUtil.close_1($inputStream)
        } catch {
            $jcaughtN70668 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70668, [Exception])) {
                $e = $jcaughtN70668
            $this.streamUtil.close_1($inputStream)
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.ADD, $e)
            } else {
                throw $jcaughtN70668
            }
        }
        if (([JR]::isNull($byteArray))) {
            return $stringList
        }
        $size = $byteArray.Length
        $index = 0
        $startIndex = 0
        $returnLine = 0
        while (($index -lt $size)) {
            $startIndex = $index
            while ((($index -lt [JR]::i32($size - 1)) -and ($byteArray[$index] -ne [JR]::i8(10)))) {
                $index++
            }
            if (($includeReturnLine -eq 0)) {
                if ((($index -gt 0) -and ($byteArray[[JR]::i32($index - 1)] -eq [JR]::i8(13)))) {
                    $returnLine = 1
                } else {
                    $returnLine = 0
                }
            }
            $s = [JString]::newString_3($byteArray, $startIndex, ([JR]::i32([JR]::i32([JR]::i32($index + $includeReturnLine) - $returnLine) - $startIndex)))
            $stringList.add_1($s)
            $index++
        }
        return $stringList
        return $null
    }
    [object] createStringFromArrayOfStrings_1($stringArray) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $size = $stringArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $stringMaker.append_1($stringArray[$index])
        }
        return $stringMaker.toString_0()
        return $null
    }
}


