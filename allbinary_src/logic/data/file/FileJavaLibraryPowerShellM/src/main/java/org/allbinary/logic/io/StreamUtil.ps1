# Generated Code Do Not Modify
# package org.allbinary.logic.io

class StreamUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static StreamUtil() {
        [StreamUtil]::instance = [StreamUtil]::new().jinit_StreamUtil_0()
    }

    [void] initFields_StreamUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [StreamUtil]::instance
        return $null
    }
    [object] jinit_StreamUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_StreamUtil()
        return $this
    }
    [object] get_3($inputStream, $outputStream, $buffer) {
        $len = 0
        while ($true) {
            $len = $inputStream.read_3($buffer, 0, $buffer.Length)
            if (($len -ne [JR]::i32(-1))) {
            } else {
                break
            }
            $outputStream.write_3($buffer, 0, $len)
        }
        return $outputStream
        return $null
    }
    [object] getByteArray_3($inputStream, $outputStream2, $byteArray) {
        $outputStream = $outputStream2
        try {
            $this.get_3($inputStream, $outputStream, $byteArray)
            return $outputStream.toByteArray_0()
        } catch {
            $jcaughtN66769 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66769, [Exception])) {
                $e = $jcaughtN66769
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN66769
            }
        } finally {
            $this.close_1($outputStream)
        }
        return $null
    }
    [object] close_1($closeable) {
        try {
            if ((-not [JR]::isNull($closeable))) {
                $closeable.close_0()
            }
            return $true
        } catch {
            $jcaughtN67040 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67040, [Exception])) {
                $e = $jcaughtN67040
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CLOSE, $e)
            return $false
            } else {
                throw $jcaughtN67040
            }
        }
        return $null
    }
}


