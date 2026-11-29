# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory

class DirectoryOrIncludeFileExtensionBooleanFileVisitor : IncludeFileExtensionsBooleanFileVisitor {
    [object] $includesString = $null

    [void] initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor() {
    }
    [object] jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1($filterStringBasicArrayList_l) {
        $this.jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList_l)
        $this.initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor()
        $this.includesString = $null
        return $this
    }
    [object] jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2($filterStringBasicArrayList_l, $includesString_l) {
        $this.jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList_l)
        $this.initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor()
        $this.includesString = $includesString_l
        return $this
    }
    [object] visit_1($file) {
        if ($file.isDirectory_0()) {
            return $true
        }
        if ((([JR]::isNull($this.includesString)) -or ($file.getAbsolutePath_0().indexOf_1($this.includesString) -ge 0))) {
            return ([IncludeFileExtensionsBooleanFileVisitor]$this).visit_1($file)
        } else {
            return $false
        }
        return $null
    }
}


