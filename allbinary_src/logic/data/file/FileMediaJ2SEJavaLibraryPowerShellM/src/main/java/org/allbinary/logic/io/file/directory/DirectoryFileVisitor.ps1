# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory

class DirectoryFileVisitor : JObject {
    static [string] $jinterfaces = ' VisitorInterface FileFilter '

    [void] initFields_DirectoryFileVisitor() {
    }
    [object] jinit_DirectoryFileVisitor_0() {
        $this.jinit_JObject_0()
        $this.initFields_DirectoryFileVisitor()
        return $this
    }
    [object] accept_1($arg0) {
        return ($this.visit_1($arg0)).booleanValue_0()
        return $null
    }
    [object] visit_1($anyType) {
        $file = $anyType
        $index = 1
        $aFile = $file.getParentFile_0()
        while ((-not [JR]::isNull((($aFile = $aFile.getParentFile_0()))))) {
            $index++
        }
        if (($file.isDirectory_0() -and ($index -lt 5))) {
            return $true
        }
        return $false
        return $null
    }
}


