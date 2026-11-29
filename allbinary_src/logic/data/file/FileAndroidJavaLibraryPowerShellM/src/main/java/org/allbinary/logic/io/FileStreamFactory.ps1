# Generated Code Do Not Modify
# package org.allbinary.logic.io

class FileStreamFactory : JObject {
    [object] $context = $null
    static [object] $SINGLETON = $null

    static FileStreamFactory() {
        [FileStreamFactory]::SINGLETON = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_FileStreamFactory() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([FileStreamFactory]::SINGLETON, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [FileStreamFactory]::SINGLETON = [FileStreamFactory]::new().jinit_FileStreamFactory_1([ResourceUtil]::getInstance_0().getContext_0())
        }
        return [FileStreamFactory]::SINGLETON
        return $null
    }
    [object] jinit_FileStreamFactory_1($context_l) {
        $this.jinit_JObject_0()
        $this.initFields_FileStreamFactory()
        $this.context = $context_l
        return $this
    }
    [object] getFileInputStreamInstance_2($path, $fileName) {
        return [AbFileInputStream]::new().jinit_AbFileInputStream_1($this.getContext_0().openFileInput_1($fileName))
        return $null
    }
    [object] getFileOutputStreamInstance_2($path, $fileName) {
        $context_l = $this.getContext_0()
        $context_l.deleteFile_1($fileName)
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_1($context_l.openFileOutput_2($fileName, 0))
        return $null
    }
    [void] delete_2($path, $fileName) {
        $this.getContext_0().deleteFile_1($fileName)
    }
    [object] getContext_0() {
        return $this.context
        return $null
    }
}


