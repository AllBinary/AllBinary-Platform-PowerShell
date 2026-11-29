# Generated Code Do Not Modify
# package org.allbinary.logic.io

class AbFileOutputStream : FileOutputStream {

    [void] initFields_AbFileOutputStream() {
    }
    static [object] createFromAbFile_1($file) {
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_2($file.getPath_0(), $false)
        return $null
    }
    static [object] createFromAbFileAppend_2($file, $append) {
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_2($file.getPath_0(), $append)
        return $null
    }
    static [object] createFromFilePath_1($name) {
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_2($name, $false)
        return $null
    }
    static [object] createFromFilePathAppend_2($name, $append) {
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_2($name, $append)
        return $null
    }
    [object] jinit_AbFileOutputStream_2($name, $append) {
        $this.jinit_FileOutputStream_2($name, $append)
        $this.initFields_AbFileOutputStream()
        return $this
    }
}


