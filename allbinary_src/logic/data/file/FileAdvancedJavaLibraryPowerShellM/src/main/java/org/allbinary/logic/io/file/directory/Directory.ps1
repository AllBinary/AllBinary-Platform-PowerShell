# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory

class Directory : JObject {
    static [object] $instance = $null

    static Directory() {
        [Directory]::instance = [Directory]::new().jinit_Directory_0()
    }

    [void] initFields_Directory() {
    }
    static [object] getInstance_0() {
        return [Directory]::instance
        return $null
    }
    [object] jinit_Directory_0() {
        $this.jinit_JObject_0()
        $this.initFields_Directory()
        return $this
    }
    [object] create_1([object]$directoryAbPath) {
        return $this.create_1($directoryAbPath.toFileSystemString_0())
        return $null
    }
    [void] remove_1([object]$existingDirectoryAbPath) {
        $this.remove_1($existingDirectoryAbPath.toFileSystemString_0())
    }
    [object] create_1([string]$directory) {
        try {
            $directoryFile = [FileFactory]::getInstance_0().getInstance_1($directory)
            if ((-not $directoryFile.isDirectory_0())) {
                [PreLogUtil]::put_3(('Creating Directories: ' + $directory), $this, 'create')
                if ((-not $directoryFile.mkdirs_0())) {
                    return $false
                }
            }
            return $true
        } catch {
            $jcaughtN68648 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68648, [Exception])) {
                $e = $jcaughtN68648
            [PreLogUtil]::putOE_4(('Error Creating Directories: ' + $directory), $this, 'create', $e)
            return $false
            } else {
                throw $jcaughtN68648
            }
        }
        return $null
    }
    [void] remove_1([string]$existingDirectory) {
        $existingDirectoryFile = [FileFactory]::getInstance_0().getInstance_1($existingDirectory)
        if ($existingDirectoryFile.isDirectory_0()) {
            if (($existingDirectoryFile.list_0().Length -gt 0)) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1((('Did not remove category: ' + $existingDirectory) + ' because files exist')))
            } elseif ($existingDirectoryFile.delete_0()) {
                [PreLogUtil]::put_3(('Successfully Removed: ' + $existingDirectory), 'Directory', 'remove')
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Category Directory Is Missing:' + $existingDirectory)))
        }
    }
    [object] search_2([object]$fileFilter, [object]$file) {
        return $this.search_3($fileFilter, $file, $false)
        return $null
    }
    [object] search_3([object]$fileFilter, [object]$file, [bool]$isRecursiveSearch) {
        $fileList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $recursiveFileList = $null
        if ($file.isDirectory_0()) {
            $fileArray = $file.listFilesFileFilter_1($fileFilter)
            if (([JR]::isNull($fileArray))) {
                return $fileList
            }
            $files = [FileWrapperUtil]::wrapFiles_1($fileArray)
            if (([JR]::isNull($files))) {
                return $fileList
            }
            $size = $files.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $fileList.add_1($files[$index])
                if ($isRecursiveSearch) {
                    $recursiveFileList = $this.search_3($fileFilter, $files[$index], $isRecursiveSearch)
                    $fileList.addAllList_1($recursiveFileList)
                }
            }
        }
        return $fileList
        return $null
    }
    [object] search_1($file) {
        return $this.search_2($file, $false)
        return $null
    }
    [object] search_2([object]$file, [bool]$isRecursiveSearch) {
        $fileList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $recursiveFileList = $null
        if ($file.isDirectory_0()) {
            $fileArray = $file.listFiles_0()
            if (([JR]::isNull($fileArray))) {
                return $fileList
            }
            $files = [FileWrapperUtil]::wrapFiles_1($fileArray)
            if (([JR]::isNull($files))) {
                return $fileList
            }
            $index = 0
            for (; ($index -lt $files.Length); $index++) {
                $fileList.add_1($files[$index])
                if ($isRecursiveSearch) {
                    $recursiveFileList = $this.search_2($files[$index], $isRecursiveSearch)
                    $fileList.addAllList_1($recursiveFileList)
                }
            }
        }
        return $fileList
        return $null
    }
    [object] search_2([string]$searchValue, [object]$file) {
        return $this.search_3($searchValue, $file, $false)
        return $null
    }
    [object] search_3([string]$searchValue, [object]$file, [bool]$isRecursiveSearch) {
        $fileList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $recursiveFileList = $null
        if ($file.isDirectory_0()) {
            $fileArray = $file.listFiles_0()
            if (([JR]::isNull($fileArray))) {
                return $fileList
            }
            $files = [FileWrapperUtil]::wrapFiles_1($fileArray)
            if (([JR]::isNull($files))) {
                return $fileList
            }
            $index = 0
            for (; ($index -lt $files.Length); $index++) {
                if (($files[$index].getPath_0().indexOf_1($searchValue) -ge 0)) {
                    $fileList.add_1($files[$index])
                }
                if ($isRecursiveSearch) {
                    $recursiveFileList = $this.search_3($searchValue, $files[$index], $isRecursiveSearch)
                    $fileList.addAllList_1($recursiveFileList)
                }
            }
        }
        return $fileList
        return $null
    }
    [object] search_2([int]$level, [object]$file) {
        return $this.search_3($level, $file, $false)
        return $null
    }
    [object] search_3([int]$level, [object]$file, [bool]$isRecursiveSearch) {
        $fileList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $recursiveFileList = $null
        if ($file.isDirectory_0()) {
            $fileArray = $file.listFiles_0()
            if (([JR]::isNull($fileArray))) {
                return $fileList
            }
            $files = [FileWrapperUtil]::wrapFiles_1($fileArray)
            if (([JR]::isNull($files))) {
                return $fileList
            }
            $index = 0
            for (; ($index -lt $files.Length); $index++) {
                $fileList.add_1($files[$index])
                if (($level -le 0)) {
                    return $fileList
                }
                $recursiveFileList = $this.search_3([JR]::i32($level - 1), $files[$index], $isRecursiveSearch)
                $fileList.addAllList_1($recursiveFileList)
            }
        }
        return $fileList
        return $null
    }
}


