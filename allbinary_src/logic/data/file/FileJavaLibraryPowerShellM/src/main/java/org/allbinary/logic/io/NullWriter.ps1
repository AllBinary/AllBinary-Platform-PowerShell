# Generated Code Do Not Modify
# package org.allbinary.logic.io

class NullWriter : Writer {
    static [object] $NULL_WRITER = $null

    static NullWriter() {
        [NullWriter]::NULL_WRITER = [NullWriter]::new().jinit_NullWriter_0()
    }

    [void] initFields_NullWriter() {
    }

    [object] jinit_NullWriter_0() {
        $this.jinit_Writer_0()
        $this.initFields_NullWriter()
        return $this
    }
    [void] write_1([int]$c) {
    }
    [void] write_3([array]$cbuf, [int]$off, [int]$len) {
    }
    [void] write_1([string]$str) {
    }
    [void] write_3([string]$str, [int]$off, [int]$len) {
    }
    [void] flush_0() {
    }
    [void] close_0() {
    }
}


