# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory

class DirectoryBooleanFileVisitor : JObject {
    static [string] $jinterfaces = ' VisitorInterface '

    [void] initFields_DirectoryBooleanFileVisitor() {
    }
    [object] jinit_DirectoryBooleanFileVisitor_0() {
        $this.jinit_JObject_0()
        $this.initFields_DirectoryBooleanFileVisitor()
        return $this
    }
    [object] visit_1([object]$anyType) {
        return $this.visit_1($anyType)
        return $null
    }
    [object] visit_1([object]$file) {
        if ($file.isDirectory_0()) {
            return $true
        }
        return $false
        return $null
    }
}


