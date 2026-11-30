# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class AbFileSystem : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $instance = $null

    static AbFileSystem() {
        [AbFileSystem]::instance = [AbFileSystem]::new().jinit_AbFileSystem_0()
    }

    [void] initFields_AbFileSystem() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_AbFileSystem_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbFileSystem()
        return $this
    }
    static [object] getInstance_0() {
        return [AbFileSystem]::instance
        return $null
    }
    [object] isDirectoryOrFile_1($path) {
        return $false
        return $null
    }
    [object] isDirectory_1($path) {
        return $false
        return $null
    }
    [object] getFilesAsStringArrayForPath_1($currentDirPath) {
        return [StringUtil]::getInstance_0().getArrayInstance_0()
        return $null
    }
    [object] readAsString_1($fileName) {
        $bytes = [sbyte[]]::new(1000000)
        return $this.readAsString_2($fileName, $bytes)
        return $null
    }
    [object] readAsString_2($fileName, $bytes) {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] close_1($closeable) {
        try {
            if ((-not [JR]::isNull($closeable))) {
                $inputStream = ($closeable)
                $inputStream.close_0()
            }
            return $true
        } catch {
            $jcaughtN67091 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67091, [Exception])) {
                $e = $jcaughtN67091
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CLOSE, $e)
            return $false
            } else {
                throw $jcaughtN67091
            }
        }
        return $null
    }
}


