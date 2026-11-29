# Generated Code Do Not Modify
# package org.allbinary.logic.io

class AbFileInputStream : InputStream {
    [object] $fileInputStream = $null

    [void] initFields_AbFileInputStream() {
    }
    [object] jinit_AbFileInputStream_1($fileInputStream_l) {
        $this.jinit_InputStream_0()
        $this.initFields_AbFileInputStream()
        $this.fileInputStream = $fileInputStream_l
        return $this
    }
    [void] mark_1($readlimit) {
        $this.fileInputStream.mark_1($readlimit)
    }
    [object] markSupported_0() {
        return $this.fileInputStream.markSupported_0()
        return $null
    }
    [void] reset_0() {
        $this.fileInputStream.reset_0()
    }
    [object] available_0() {
        return $this.fileInputStream.available_0()
        return $null
    }
    [void] close_0() {
        $this.fileInputStream.close_0()
    }
    [object] getChannel_0() {
        return $this.fileInputStream.getChannel_0()
        return $null
    }
    [object] read_0() {
        return $this.fileInputStream.read_0()
        return $null
    }
    [object] read_1($b) {
        return $this.fileInputStream.read_1($b)
        return $null
    }
    [object] read_3($buffer, $offset, $count) {
        return $this.fileInputStream.read_3($buffer, $offset, $count)
        return $null
    }
    [object] skip_1($n) {
        return $this.fileInputStream.skip_1($n)
        return $null
    }
}


