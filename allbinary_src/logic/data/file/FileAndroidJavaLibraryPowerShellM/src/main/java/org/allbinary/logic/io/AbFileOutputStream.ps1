# Generated Code Do Not Modify
# package org.allbinary.logic.io

class AbFileOutputStream : OutputStream {
    [object] $fileOutputStream = $null

    [void] initFields_AbFileOutputStream() {
    }
    static [object] createFromAbFile_1($file) {
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_1([FileOutputStream]::new().jinit_FileOutputStream_1([AbFileNativeUtil]::get_1($file)))
        return $null
    }
    static [object] createFromAbFileAppend_2($file, $append) {
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_1([FileOutputStream]::new().jinit_FileOutputStream_1($file.getPath_0()))
        return $null
    }
    static [object] createFromFilePath_1($name) {
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_1([FileOutputStream]::new().jinit_FileOutputStream_1($name))
        return $null
    }
    static [object] createFromFilePathAppend_2($name, $append) {
        return [AbFileOutputStream]::new().jinit_AbFileOutputStream_1([FileOutputStream]::new().jinit_FileOutputStream_1($name))
        return $null
    }
    [object] jinit_AbFileOutputStream_1($fileOutputStream_l) {
        $this.jinit_OutputStream_0()
        $this.initFields_AbFileOutputStream()
        $this.fileOutputStream = $fileOutputStream_l
        return $this
    }
    [void] close_0() {
        $this.fileOutputStream.close_0()
    }
    [object] getChannel_0() {
        return $this.fileOutputStream.getChannel_0()
        return $null
    }
    [void] write_1([array]$buffer) {
        $this.fileOutputStream.write_1($buffer)
    }
    [void] write_3($buffer, $offset, $count) {
        $this.fileOutputStream.write_3($buffer, $offset, $count)
    }
    [void] write_1([int]$b) {
        $this.fileOutputStream.write_1($b)
    }
}


