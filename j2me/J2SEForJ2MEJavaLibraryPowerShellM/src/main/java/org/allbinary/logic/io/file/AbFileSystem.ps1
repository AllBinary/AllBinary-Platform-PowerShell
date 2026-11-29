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
        $file = [File]::new().jinit_File_1($path)
        return ($file.isDirectory_0() -or $file.isFile_0())
        return $null
    }
    [object] isDirectory_1($path) {
        return [File]::new().jinit_File_1($path).isDirectory_0()
        return $null
    }
    [object] getFilesAsStringArrayForPath_1($currentDirPath) {
        $file = [File]::new().jinit_File_1($currentDirPath)
        if ($file.exists_0()) {
            return $file.list_0()
        } else {
            return [StringUtil]::getInstance_0().getArrayInstance_0()
        }
        return $null
    }
    [object] readAsString_1($fileName) {
        $bytes = [sbyte[]]::new(1000000)
        return $this.readAsString_2($fileName, $bytes)
        return $null
    }
    [object] readAsString_2($fileName, $bytes) {
        $closeable = [NullUtil]::getInstance_0().NULL_OBJECT
        try {
            $idFile = [FileInputStream]::new().jinit_FileInputStream_1($fileName)
            $closeable = $idFile
            $size = $idFile.read_1($bytes)
            if (($size -gt 0)) {
                return [JString]::newString_3($bytes, 0, $size)
            }
        } catch {
            $jcaughtN70581 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70581, [Exception])) {
                $e = $jcaughtN70581
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'readAsString', $e)
            } else {
                throw $jcaughtN70581
            }
        } finally {
            $this.close_1($closeable)
        }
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
            $jcaughtN71036 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71036, [Exception])) {
                $e = $jcaughtN71036
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CLOSE, $e)
            return $false
            } else {
                throw $jcaughtN71036
            }
        }
        return $null
    }
    static [void] main_1($args_) {
        $isDirectory = [AbFileSystem]::getInstance_0().isDirectory_1('c:')
        [JSystem]::out.println_1(('isDirectory: ' + [JR]::str($isDirectory)))
    }
}


