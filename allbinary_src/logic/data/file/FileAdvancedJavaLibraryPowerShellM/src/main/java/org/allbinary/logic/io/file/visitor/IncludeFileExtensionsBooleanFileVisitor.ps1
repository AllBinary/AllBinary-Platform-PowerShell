# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.visitor

class IncludeFileExtensionsBooleanFileVisitor : BooleanFileVisitor {

    [void] initFields_IncludeFileExtensionsBooleanFileVisitor() {
    }
    [object] jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList_l) {
        $this.jinit_BooleanFileVisitor_1($filterStringBasicArrayList_l)
        $this.initFields_IncludeFileExtensionsBooleanFileVisitor()
        return $this
    }
    [object] visit_1($file) {
        if (($this.getFilterStringBasicArrayList_0().size_0() -eq 0)) {
            return $false
        }
        return ([BooleanFileVisitor]$this).visit_1($file)
        return $null
    }
    [object] visit_2($file, $fileNameString) {
        $fileNameAndExtension = $file.getPath_0()
        if (($fileNameAndExtension.length_0() -gt $fileNameString.length_0())) {
            $startIndex = [JR]::i32($fileNameAndExtension.length_0() - $fileNameString.length_0())
            $fileName = $fileNameAndExtension.substring_1($startIndex)
            if (($fileName.compareTo_1($fileNameString) -eq 0)) {
                return $true
            }
        }
        return $false
        return $null
    }
}


