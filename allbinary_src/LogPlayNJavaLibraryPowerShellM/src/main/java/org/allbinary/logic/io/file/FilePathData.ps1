# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FilePathData : JObject {
    [object] $SEPARATORCHAR = 0
    [object] $PATH_START = $null
    static [object] $instance = $null

    static FilePathData() {
        [FilePathData]::instance = [FilePathData]::new().jinit_FilePathData_0()
    }

    [void] initFields_FilePathData() {
        $this.SEPARATORCHAR = 92
        $this.PATH_START = "\\"
    }
    static [object] getInstance_0() {
        return [FilePathData]::instance
        return $null
    }
    [object] jinit_FilePathData_0() {
        $this.jinit_JObject_0()
        $this.initFields_FilePathData()
        return $this
    }
}


