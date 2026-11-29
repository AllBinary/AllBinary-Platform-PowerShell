# Generated Code Do Not Modify
# package org.allbinary.logic.io

class NullOutputStream : OutputStream {
    static [object] $NULL_OUTPUT_STREAM = $null

    static NullOutputStream() {
        [NullOutputStream]::NULL_OUTPUT_STREAM = [NullOutputStream]::new().jinit_NullOutputStream_0()
    }

    [void] initFields_NullOutputStream() {
    }

    [object] jinit_NullOutputStream_0() {
        $this.jinit_OutputStream_0()
        $this.initFields_NullOutputStream()
        return $this
    }
    [void] write_1($b) {
    }
    [void] write_3($b, $off, $len) {
    }
    [void] close_0() {
    }
}


