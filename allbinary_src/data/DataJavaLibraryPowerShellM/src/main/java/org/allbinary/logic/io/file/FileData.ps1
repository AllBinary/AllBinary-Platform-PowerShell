# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileData : JObject {
    [object] $NAME = $null
    [object] $ISFILE = $null
    [object] $ISDIRECTORY = $null
    [object] $ISHIDDEN = $null
    [object] $ISABSOLUTE = $null
    [object] $ROOT_NAME = $null
    [object] $PATH = $null
    [object] $ABSOLUTE_PATH = $null
    [object] $CANONICAL_PATH = $null
    [object] $PARENT = $null
    [object] $MINLEN = 0
    [object] $MAXLEN = 0
    [object] $MAXIMAGEFILESIZE = 0
    [object] $MINIMAGEFILESIZE = 0
    [object] $MAXDOWNLOADABLEFILESIZE = 0
    [object] $MINDOWNLOADABLEFILESIZE = 0
    static [object] $instance = $null

    static FileData() {
        [FileData]::instance = [FileData]::new().jinit_FileData_0()
    }

    [void] initFields_FileData() {
        $this.NAME = 'FILE_NAME'
        $this.ISFILE = 'FILE_ISFILE'
        $this.ISDIRECTORY = 'FILE_ISDIRECTORY'
        $this.ISHIDDEN = 'FILE_ISHIDDEN'
        $this.ISABSOLUTE = 'FILE_ISABSOLUTE'
        $this.ROOT_NAME = 'FILE_ROOT_NAME'
        $this.PATH = 'FILE_PATH'
        $this.ABSOLUTE_PATH = 'FILE_ABSOLUTE_PATH'
        $this.CANONICAL_PATH = 'FILE_CANONICAL_PATH'
        $this.PARENT = 'FILE_PARENT'
        $this.MINLEN = 1
        $this.MAXLEN = 120
        $this.MAXIMAGEFILESIZE = 1048576
        $this.MINIMAGEFILESIZE = 32
        $this.MAXDOWNLOADABLEFILESIZE = [JR]::imul(1048576, 20)
        $this.MINDOWNLOADABLEFILESIZE = 1
    }
    static [object] getInstance_0() {
        return [FileData]::instance
        return $null
    }
    [object] jinit_FileData_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileData()
        return $this
    }
}


