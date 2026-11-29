# Generated Code Do Not Modify
# package org.allbinary.logic.io.path

class AbFilePath : AbPath {

    [void] initFields_AbFilePath() {
    }
    [object] jinit_AbFilePath_1($aPath) {
        $this.jinit_AbPath_2([StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.initFields_AbFilePath()
        $pathData = [AbPathData]::getInstance_0()
        $abPathUtil_l = [PathUtil]::getInstance_0()
        $this.schema = $this.getSchema_1($aPath)
        $this.setName_1($pathData.getNameFromPath_1($aPath))
        $this.setPath_1($abPathUtil_l.adjust_1($this.getPathFromPath_1($abPathUtil_l.removeNameFromPath_1($aPath).toString_0())))
        return $this
    }
}


