# Generated Code Do Not Modify
# package org.allbinary.logic.io

class NullReader : Reader {
    static [object] $NULL_READER = $null

    static NullReader() {
        [NullReader]::NULL_READER = [NullReader]::new().jinit_NullReader_0()
    }

    [void] initFields_NullReader() {
    }

    [object] jinit_NullReader_0() {
        $this.jinit_Reader_0()
        $this.initFields_NullReader()
        return $this
    }
    [object] read_0() {
        return [JR]::i32(-1)
        return $null
    }
    [object] read_3($cbuf, $off, $len) {
        return [JR]::i32(-1)
        return $null
    }
    [object] ready_0() {
        return $false
        return $null
    }
    [object] skip_1($n) {
        return 0L
        return $null
    }
    [void] close_0() {
    }
}


