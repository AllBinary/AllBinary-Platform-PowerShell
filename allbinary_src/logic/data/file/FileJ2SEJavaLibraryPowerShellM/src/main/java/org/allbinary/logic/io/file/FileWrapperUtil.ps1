# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileWrapperUtil : JObject {

    [void] initFields_FileWrapperUtil() {
    }

    [object] jinit_FileWrapperUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileWrapperUtil()
        return $this
    }
    static [object] wrapFiles_1($files) {
        try {
            $abFileArray = [object[]]::new($files.Length)
            $index = [JR]::i32($files.Length - 1)
            for (; ($index -ge 0); $index--) {
                $abFileArray[$index] = [AbFile]::new().jinit_AbFile_1($files[$index])
            }
            return $abFileArray
        } catch {
            $jcaughtN66197 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66197, [Exception])) {
                $e = $jcaughtN66197
            [PreLogUtil]::putSE_4('Exception Wrapping Files', 'FileWrapperUtil', 'wrapFiles', $e)
            return [object[]]::new(0)
            } else {
                throw $jcaughtN66197
            }
        }
        return $null
    }
    static [object] wrapFile_1($file) {
        try {
            return [AbFile]::new().jinit_AbFile_1($file)
        } catch {
            $jcaughtN66630 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66630, [Exception])) {
                $e = $jcaughtN66630
            [PreLogUtil]::putSE_4('Exception Wrapping File', 'FileWrapperUtil', 'wrapFile', $e)
            return [AbFile]::NULL_FILE
            } else {
                throw $jcaughtN66630
            }
        }
        return $null
    }
}


