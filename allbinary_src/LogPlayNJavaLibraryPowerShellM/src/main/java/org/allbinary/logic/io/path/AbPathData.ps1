# Generated Code Do Not Modify
# package org.allbinary.logic.io.path

class AbPathData : JObject {
    [object] $EXTENSION_SEP = $null
    [object] $SEPARATORCHAR = 0
    [object] $SEPARATOR = $null
    static [object] $instance = $null

    static AbPathData() {
        [AbPathData]::instance = [AbPathData]::new().jinit_AbPathData_0()
    }

    [void] initFields_AbPathData() {
        $this.EXTENSION_SEP = [CommonSeps]::getInstance_0().PERIOD
        $this.SEPARATORCHAR = 47
        $this.SEPARATOR = [CommonSeps]::getInstance_0().FORWARD_SLASH
    }
    static [object] getInstance_0() {
        return [AbPathData]::instance
        return $null
    }
    [object] jinit_AbPathData_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbPathData()
        return $this
    }
    [object] getExtensionIndex_1($filePath) {
        $indexOfFileExtensionDelmiter = $filePath.lastIndexOf_1($this.EXTENSION_SEP)
        $indexOfLatDelimiter = $filePath.lastIndexOf_1($this.SEPARATORCHAR)
        if (($indexOfFileExtensionDelmiter -lt 0)) {
            return [JR]::i32(-1)
        }
        if (($indexOfFileExtensionDelmiter -lt $indexOfLatDelimiter)) {
            return [JR]::i32(-1)
        }
        return $indexOfFileExtensionDelmiter
        return $null
    }
    [object] getExtensionWithDot_1($filePath) {
        $indexOfFileExtensionDelmiter = $this.getExtensionIndex_1($filePath)
        $extension = [StringUtil]::getInstance_0().EMPTY_STRING
        if (($indexOfFileExtensionDelmiter -ge 0)) {
            $extension = $filePath.substring_1($indexOfFileExtensionDelmiter)
        }
        return $extension
        return $null
    }
    [object] getExtension_1($filePath) {
        $indexOfFileExtensionDelmiter = $this.getExtensionIndex_1($filePath)
        $extension = [StringUtil]::getInstance_0().EMPTY_STRING
        if (($indexOfFileExtensionDelmiter -ge 0)) {
            $extension = $filePath.substring_1([JR]::i32($indexOfFileExtensionDelmiter + 1))
        }
        return $extension
        return $null
    }
    [object] getNameFromPath_1($path) {
        $endIndex = $path.lastIndexOf_1($this.SEPARATORCHAR)
        if (($endIndex -lt 0)) {
            $endIndex = $path.lastIndexOf_1([FilePathData]::getInstance_0().SEPARATORCHAR)
        }
        if (($endIndex -lt 0)) {
            return $path
        }
        if (($path.length_0() -eq [JR]::i32($endIndex + 1))) {
            $categoryName = $path.substring_2(0, $endIndex)
            return $this.getNameFromPath_1($categoryName)
        } else {
            $categoryName = $path.substring_1([JR]::i32($endIndex + 1))
            return $categoryName
        }
        return $null
    }
    [object] removeNameFromPath_1($path) {
        $endIndex = $path.lastIndexOf_1($this.SEPARATORCHAR)
        if (($endIndex -lt 0)) {
            $endIndex = $path.lastIndexOf_1([FilePathData]::getInstance_0().SEPARATORCHAR)
        }
        if (($endIndex -lt 0)) {
            return [StringUtil]::getInstance_0().EMPTY_STRING
        }
        if (($path.length_0() -eq [JR]::i32($endIndex + 1))) {
            return $this.removeNameFromPath_1($path.substring_2(0, [JR]::i32($endIndex - 1)))
        } else {
            $pathWithoutName = $path.substring_2(0, $endIndex)
            return $pathWithoutName
        }
        return $null
    }
}


