# Generated Code Do Not Modify
# package org.allbinary.logic.io

class FileStreamFactory : JObject {
    static [object] $SINGLETON = $null

    static FileStreamFactory() {
        [FileStreamFactory]::SINGLETON = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_FileStreamFactory() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([FileStreamFactory]::SINGLETON, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [FileStreamFactory]::SINGLETON = [FileStreamFactory]::new().jinit_FileStreamFactory_0()
        }
        return [FileStreamFactory]::SINGLETON
        return $null
    }
    [object] jinit_FileStreamFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileStreamFactory()
        return $this
    }
    [object] getFileInputStreamInstance_2($path, $fileName) {
        $FILEABPATH = [AbPath]::new().jinit_AbPath_2($path, $fileName)
        $file = [AbFile]::createAbFileFromAbPath_1($FILEABPATH)
        return [AbFileInputStream]::createFromAbFile_1($file)
        return $null
    }
    [object] getFileOutputStreamInstance_2($path, $fileName) {
        $FILEABPATH = [AbPath]::new().jinit_AbPath_2($path, $fileName)
        $file = [AbFile]::createAbFileFromAbPath_1($FILEABPATH)
        if ($file.exists_0()) {
            $file.delete_0()
            $file.createNewFile_0()
        }
        return [AbFileOutputStream]::createFromAbFile_1($file)
        return $null
    }
    [void] delete_2($path, $fileName) {
        $FILEABPATH = [AbPath]::new().jinit_AbPath_2($path, $fileName)
        $file = [AbFile]::createAbFileFromAbPath_1($FILEABPATH)
        $file.delete_0()
    }
}


