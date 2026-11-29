# Generated Code Do Not Modify
# package org.allbinary.logic.io

class LineReader : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $fileName = $null
    [object] $string = $null
    [object] $index = 0
    [object] $idFile = $null
    [object] $idData = $null

    [void] initFields_LineReader() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.index = 0
    }
    [object] jinit_LineReader_1($fileName_l) {
        $this.jinit_JObject_0()
        $this.initFields_LineReader()
        try {
            $bytes = [sbyte[]]::new(100000)
            $this.fileName = $fileName_l
            $this.idFile = [AbFileInputStream]::new().jinit_AbFileInputStream_1($fileName_l)
            $this.idFile.read_1($bytes)
            $this.string = [JString]::newString_1($bytes)
        } catch {
            $jcaughtN69261 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69261, [Exception])) {
                $e = $jcaughtN69261
            $this.logUtil.put_4(('File: ' + $fileName_l), $this, 'LineReader', $e)
            if ($true) {
            }
            } else {
                throw $jcaughtN69261
            }
        }
        return $this
    }
    [object] hasNext_0() {
        try {
            $nextIndex = $this.string.indexOf_2([CommonSeps]::getInstance_0().NEW_LINE, $this.index)
            if (($nextIndex -eq [JR]::i32(-1))) {
                return $false
            }
            return $true
        } catch {
            $jcaughtN69613 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69613, [Exception])) {
                $e = $jcaughtN69613
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'hasNext', $e)
            if ($true) {
            }
            return $false
            } else {
                throw $jcaughtN69613
            }
        }
        return $null
    }
    [object] next_0() {
        try {
            $nextIndex = $this.string.indexOf_2([CommonSeps]::getInstance_0().NEW_LINE, $this.index)
            if (($nextIndex -eq [JR]::i32(-1))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('next() should have been called first'))
            }
            $temp = $this.string.substring_2($this.index, $nextIndex)
            $this.index = [JR]::i32($nextIndex + 1)
            return $temp
        } catch {
            $jcaughtN69887 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69887, [Exception])) {
                $e = $jcaughtN69887
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'next', $e)
            if ($true) {
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69887
            }
        }
        return $null
    }
}


