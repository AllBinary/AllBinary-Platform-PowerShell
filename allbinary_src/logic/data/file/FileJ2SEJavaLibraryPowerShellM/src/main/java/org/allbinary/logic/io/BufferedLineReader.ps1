# Generated Code Do Not Modify
# package org.allbinary.logic.io

class BufferedLineReader : JObject {
    [object] $tmpIn = $null

    [void] initFields_BufferedLineReader() {
    }
    [object] jinit_BufferedLineReader_1($file) {
        $this.jinit_JObject_0()
        $this.initFields_BufferedLineReader()
        $this.tmpIn = [BufferedReader]::new().jinit_BufferedReader_1([FileReader]::new().jinit_FileReader_1([AbFileNativeUtil]::get_1($file)))
        return $this
    }
    [void] readUpToLines_1($readAheadIndex) {
    }
    [object] readLine_0() {
        return $this.tmpIn.readLine_0()
        return $null
    }
    [object] ready_0() {
        return $this.tmpIn.ready_0()
        return $null
    }
    [object] getSize_0() {
        return 0L
        return $null
    }
    [object] getCurrent_0() {
        return 0
        return $null
    }
}


