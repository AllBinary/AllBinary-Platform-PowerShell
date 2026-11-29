# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class AbFile : JObject {
    static [string] $jinterfaces = ' AbFileInterface '
    [object] $file = $null
    static [object] $NULL_FILE = $null

    static AbFile() {
        [AbFile]::NULL_FILE = [AbFile]::createAbFileFromRawPath_1([StringUtil]::getInstance_0().EMPTY_STRING)
    }

    [void] initFields_AbFile() {
    }
    static [object] createAbFileWithChild_2($file_l, $childPathName) {
        return [AbFile]::new().jinit_AbFile_1([File]::new().jinit_File_2($file_l.getFile_0(), $childPathName))
        return $null
    }
    static [object] createAbFile_1($filePath) {
        return [AbFile]::new().jinit_AbFile_1([File]::new().jinit_File_1([AbPath]::new().jinit_AbPath_2($filePath, [StringUtil]::getInstance_0().EMPTY_STRING).toFileSystemString_0()))
        return $null
    }
    static [object] createAbFilePathAndName_2($filePath, $fileName) {
        return [AbFile]::new().jinit_AbFile_1([File]::new().jinit_File_2([AbPath]::new().jinit_AbPath_2($filePath, [StringUtil]::getInstance_0().EMPTY_STRING).toFileSystemString_0(), $fileName))
        return $null
    }
    static [object] createAbFileFromAbPath_1($abPath) {
        return [AbFile]::new().jinit_AbFile_1([File]::new().jinit_File_1($abPath.toFileSystemString_0()))
        return $null
    }
    static [object] createAbFileFromRawPath_1($filePath) {
        return [AbFile]::new().jinit_AbFile_1([File]::new().jinit_File_1($filePath))
        return $null
    }
    [object] jinit_AbFile_1($file_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbFile()
        $this.file = $file_l
        return $this
    }
    [object] getFile_0() {
        return $this.file
        return $null
    }
    [object] getName_0() {
        return $this.file.getName_0()
        return $null
    }
    [object] getParent_0() {
        return $this.file.getParent_0()
        return $null
    }
    [object] getParentFile_0() {
        return $this.file.getParentFile_0()
        return $null
    }
    [object] getPath_0() {
        return $this.file.getPath_0()
        return $null
    }
    [object] isAbsolute_0() {
        return $this.file.isAbsolute_0()
        return $null
    }
    [object] getAbsolutePath_0() {
        return $this.file.getAbsolutePath_0()
        return $null
    }
    [object] getAbsoluteFile_0() {
        return $this.file.getAbsoluteFile_0()
        return $null
    }
    [object] getCanonicalPath_0() {
        return $this.file.getCanonicalPath_0()
        return $null
    }
    [object] getCanonicalFile_0() {
        return $this.file.getCanonicalFile_0()
        return $null
    }
    [object] toURI_0() {
        return $this.file.toURI_0()
        return $null
    }
    [object] canRead_0() {
        return $this.file.canRead_0()
        return $null
    }
    [object] canWrite_0() {
        return $this.file.canWrite_0()
        return $null
    }
    [object] exists_0() {
        return $this.file.exists_0()
        return $null
    }
    [object] isDirectory_0() {
        return $this.file.isDirectory_0()
        return $null
    }
    [object] isFile_0() {
        return $this.file.isFile_0()
        return $null
    }
    [object] isHidden_0() {
        return $this.file.isHidden_0()
        return $null
    }
    [object] lastModified_0() {
        return $this.file.lastModified_0()
        return $null
    }
    [object] length_0() {
        return [long]($this.file.length_0())
        return $null
    }
    [object] createNewFile_0() {
        return $this.file.createNewFile_0()
        return $null
    }
    [object] delete_0() {
        return $this.file.delete_0()
        return $null
    }
    [void] deleteOnExit_0() {
        $this.file.deleteOnExit_0()
    }
    [object] list_0() {
        return $this.file.list_0()
        return $null
    }
    [object] listWithFilter_1($filter) {
        return $this.file.list_1($filter)
        return $null
    }
    [object] listFiles_0() {
        return $this.file.listFiles_0()
        return $null
    }
    [object] listFilesFileNameFilter_1($filter) {
        return $this.file.listFiles_1($filter)
        return $null
    }
    [object] listFilesFileFilter_1($filter) {
        return $this.file.listFiles_1($filter)
        return $null
    }
    [object] mkdir_0() {
        return $this.file.mkdir_0()
        return $null
    }
    [object] mkdirs_0() {
        return $this.file.mkdirs_0()
        return $null
    }
    [object] renameTo_1($dest) {
        return $this.file.renameTo_1($dest.getFile_0())
        return $null
    }
    [object] setLastModified_1($time) {
        return $this.file.setLastModified_1($time)
        return $null
    }
    [object] setReadOnly_0() {
        return $this.file.setReadOnly_0()
        return $null
    }
    [object] setWritable_2($writable, $ownerOnly) {
        return $this.file.setExecutable_2($writable, $ownerOnly)
        return $null
    }
    [object] setWritable_1($writable) {
        return $this.file.setWritable_1($writable)
        return $null
    }
    [object] setReadable_2($readable, $ownerOnly) {
        return $this.file.setReadable_2($readable, $ownerOnly)
        return $null
    }
    [object] setReadable_1($readable) {
        return $this.file.setReadable_1($readable)
        return $null
    }
    [object] setExecutable_2($executable, $ownerOnly) {
        return $this.file.setExecutable_2($executable, $ownerOnly)
        return $null
    }
    [object] setExecutable_1($executable) {
        return $this.file.setExecutable_1($executable)
        return $null
    }
    [object] canExecute_0() {
        return $this.file.canExecute_0()
        return $null
    }
    [object] getTotalSpace_0() {
        return $this.file.getTotalSpace_0()
        return $null
    }
    [object] getFreeSpace_0() {
        return $this.file.getFreeSpace_0()
        return $null
    }
    [object] getUsableSpace_0() {
        return $this.file.getUsableSpace_0()
        return $null
    }
    [object] compareTo_1($pathname) {
        return $this.file.compareTo_1($pathname)
        return $null
    }
    [object] equals_1($obj) {
        return [TsUtil]::getInstance_0().equalsNotstring_2($this.file, $obj)
        return $null
    }
    [object] hashCode_0() {
        return $this.file.hashCode_0()
        return $null
    }
    [object] toString_0() {
        return $this.file.toString_0()
        return $null
    }
}


