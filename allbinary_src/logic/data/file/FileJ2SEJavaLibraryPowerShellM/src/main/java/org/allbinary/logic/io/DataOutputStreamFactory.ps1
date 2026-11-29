# Generated Code Do Not Modify
# package org.allbinary.logic.io

class DataOutputStreamFactory : JObject {
    static [object] $instance = $null

    static DataOutputStreamFactory() {
        [DataOutputStreamFactory]::instance = [DataOutputStreamFactory]::new().jinit_DataOutputStreamFactory_0()
    }

    [void] initFields_DataOutputStreamFactory() {
    }

    [object] jinit_DataOutputStreamFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DataOutputStreamFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [DataOutputStreamFactory]::instance
        return $null
    }
    [object] getInstanceForAbFile_1($file) {
        $idFileOutputStream = [AbFileOutputStream]::createFromAbFile_1($file)
        $idOutData = [AbDataOutputStream]::new().jinit_AbDataOutputStream_1($idFileOutputStream)
        return $idOutData
        return $null
    }
    [object] getInstance_2($filePath, $fileName) {
        $fileStreamFactory = [FileStreamFactory]::getInstance_0()
        $fileOutputStream = $fileStreamFactory.getFileOutputStreamInstance_2($filePath, $fileName)
        $idOutData = [AbDataOutputStream]::new().jinit_AbDataOutputStream_1($fileOutputStream)
        return $idOutData
        return $null
    }
}


