# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FilePathUtil : JObject {

    [void] initFields_FilePathUtil() {
    }
    [object] jinit_FilePathUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FilePathUtil()
        return $this
    }
    static [object] adjust_1($path) {
        $abPathData = [AbPathData]::getInstance_0()
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        $filePathData = [FilePathData]::getInstance_0()
        if ($stringValidationUtil.isEmpty_1($path)) {
            return $filePathData.PATH_START
        }
        $path = $path.replace_2($abPathData.SEPARATORCHAR, $filePathData.SEPARATORCHAR)
        return $path
        return $null
    }
}


