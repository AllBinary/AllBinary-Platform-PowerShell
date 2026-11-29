# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

class LogoImageFileUtil : JObject {
    [object] $directory = $null
    [object] $fileName = $null
    [object] $imageFileAbPath = $null

    [void] initFields_LogoImageFileUtil() {
        $this.directory = [Directory]::getInstance_0()
    }
    [object] jinit_LogoImageFileUtil_2($imageAbPath, $imageFile) {
        $this.jinit_JObject_0()
        $this.initFields_LogoImageFileUtil()
        $this.fileName = $imageFile
        $this.imageFileAbPath = $imageAbPath
        return $this
    }
    [void] saveFiles_1($fileItem) {
        if (([JR]::isNull($this.fileName))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Image File Name Was Null'))
        }
        if ((-not $this.directory.create_1($this.imageFileAbPath))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Unable to save file to non creatable directory'))
        }
        $originalImageFile = [AbFile]::createAbFile_1(($this.imageFileAbPath.toString_0() + $this.fileName))
        $originalImageFile.createNewFile_0()
        [FileUtil]::getInstance_0().write_2([ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($fileItem.get_0()), $originalImageFile)
    }
}


