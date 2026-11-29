# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.filter

class VisitorFileFilter : JObject {
    static [string] $jinterfaces = ' FileFilter '
    [object] $booleanVisitorInterface = $null

    [void] initFields_VisitorFileFilter() {
    }
    [object] jinit_VisitorFileFilter_1($booleanVisitorInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_VisitorFileFilter()
        $this.booleanVisitorInterface = $booleanVisitorInterface_l
        return $this
    }
    [object] accept_1([object]$file) {
        $abFile = [FileWrapperUtil]::wrapFile_1($file)
        $isFileAcceptable = ($this.booleanVisitorInterface.visit_1($abFile)).booleanValue_0()
        return ($isFileAcceptable -or $file.isDirectory_0())
        return $null
    }
    [object] accept_1([object]$file) {
        $isFileAcceptable = ($this.booleanVisitorInterface.visit_1($file)).booleanValue_0()
        return ($isFileAcceptable -or $file.isDirectory_0())
        return $null
    }
}


