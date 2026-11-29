# Generated Code Do Not Modify
# package org.allbinary.logic.io

class AbFileInputStream : FileInputStream {

    [void] initFields_AbFileInputStream() {
    }
    [object] jinit_AbFileInputStream_1($name) {
        $this.jinit_FileInputStream_1($name)
        $this.initFields_AbFileInputStream()
        return $this
    }
    static [object] createFromAbFile_1($file) {
        return [AbFileInputStream]::new().jinit_AbFileInputStream_1([AbFileNativeUtil]::get_1($file).getPath_0())
        return $null
    }
    static [object] createFromFile_1($file) {
        return [AbFileInputStream]::new().jinit_AbFileInputStream_1($file.getPath_0())
        return $null
    }
}


