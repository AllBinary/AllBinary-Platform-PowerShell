# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileFactory : JObject {
    static [object] $instance = $null

    static FileFactory() {
        [FileFactory]::instance = [FileFactory]::new().jinit_FileFactory_0()
    }

    [void] initFields_FileFactory() {
    }

    [object] jinit_FileFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [FileFactory]::instance
        return $null
    }
    [object] getInstance_1($filePath) {
        return [AbFile]::createAbFileFromRawPath_1($filePath)
        return $null
    }
    [object] getInstance_2($file, $childFilePath) {
        return [AbFile]::createAbFileWithChild_2($file, $childFilePath)
        return $null
    }
    [object] isFile_1($path) {
        $file = [AbFile]::createAbFile_1($path)
        if ($file.exists_0()) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


