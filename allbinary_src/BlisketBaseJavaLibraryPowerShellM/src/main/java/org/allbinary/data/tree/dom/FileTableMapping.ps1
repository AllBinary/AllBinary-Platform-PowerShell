# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class FileTableMapping : JObject {
    static [string] $jinterfaces = ' TableMappingInterface '
    [object] $file = $null

    [void] initFields_FileTableMapping() {
    }
    [object] jinit_FileTableMapping_1($file_l) {
        $this.jinit_JObject_0()
        $this.initFields_FileTableMapping()
        $this.file = $file_l
        return $this
    }
    [object] getKey_0() {
        return $this.file.getPath_0()
        return $null
    }
    [object] toVector_0() {
        $filePropertyVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $filePropertyVector.add_1($this.file.getAbsolutePath_0())
        $filePropertyVector.add_1($this.file.getCanonicalPath_0())
        $filePropertyVector.add_1($this.file.getName_0())
        $filePropertyVector.add_1($this.file.getParent_0())
        $filePropertyVector.add_1($this.file.getPath_0())
        return $filePropertyVector
        return $null
    }
    [object] toHashMap_0() {
        $filePropertyHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $pathData = [AbPathData]::getInstance_0()
        $pathUtil = [PathUtil]::getInstance_0()
        $rootFileName = $pathData.getNameFromPath_1($pathUtil.getWithoutExtension_1($this.file.getPath_0()))
        $fileData = [FileData]::getInstance_0()
        $filePropertyHashMap.put_2($fileData.ROOT_NAME, $rootFileName)
        $filePropertyHashMap.put_2($fileData.ISFILE, [JBoolean]::valueOf_1($this.file.isFile_0()).toString_0())
        $filePropertyHashMap.put_2($fileData.ISDIRECTORY, [JBoolean]::valueOf_1($this.file.isDirectory_0()).toString_0())
        $filePropertyHashMap.put_2($fileData.ISHIDDEN, [JBoolean]::valueOf_1($this.file.isHidden_0()).toString_0())
        $filePropertyHashMap.put_2($fileData.ISABSOLUTE, [JBoolean]::valueOf_1($this.file.isAbsolute_0()).toString_0())
        $filePropertyHashMap.put_2($fileData.ABSOLUTE_PATH, $this.file.getAbsolutePath_0())
        $filePropertyHashMap.put_2($fileData.CANONICAL_PATH, $this.file.getCanonicalPath_0())
        $filePropertyHashMap.put_2($fileData.NAME, $this.file.getName_0())
        $filePropertyHashMap.put_2($fileData.PARENT, $this.file.getParent_0())
        $filePropertyHashMap.put_2($fileData.PATH, $this.file.getPath_0())
        return $filePropertyHashMap
        return $null
    }
}


