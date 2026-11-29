# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

class FileUtil : JObject {
    [object] $logUtil = $null
    [object] $directory = $null
    [object] $logConfigTypeFactory = $null
    [object] $commonStrings = $null
    [object] $streamUtil = $null
    [object] $WRITE_LABEL = $null
    [object] $DATA_LABEL = $null
    [object] $WRITE_METHOD = $null
    static [object] $instance = $null

    static FileUtil() {
        [FileUtil]::instance = [FileUtil]::new().jinit_FileUtil_0()
    }

    [void] initFields_FileUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.directory = [Directory]::getInstance_0()
        $this.logConfigTypeFactory = [LogConfigTypeFactory]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.streamUtil = [StreamUtil]::getInstance_0()
        $this.WRITE_LABEL = 'Write file: '
        $this.DATA_LABEL = ' data: '
        $this.WRITE_METHOD = 'write'
    }
    static [object] getInstance_0() {
        return [FileUtil]::instance
        return $null
    }
    [object] jinit_FileUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileUtil()
        return $this
    }
    [void] write_2([object]$inputStream, [object]$file) {
        $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($file)
        $this.write_2($inputStream, $dataOutputStream)
    }
    [void] write_2([object]$inputStream, [object]$dataOutputStream) {
        try {
            $dataOutputStream = [StreamUtil]::getInstance_0().get_3($inputStream, $dataOutputStream, [sbyte[]]::new(16384))
            $dataOutputStream.flush_0()
        } finally {
            [StreamUtil]::getInstance_0().close_1($dataOutputStream)
        }
    }
    [void] write_3($inputStream, $dataOutputStream, $buffer) {
        try {
            $dataOutputStream = [StreamUtil]::getInstance_0().get_3($inputStream, $dataOutputStream, $buffer)
            $dataOutputStream.flush_0()
        } finally {
            [StreamUtil]::getInstance_0().close_1($dataOutputStream)
        }
    }
    [void] copy_2([object]$dataInputStream, [object]$dataOutputStream) {
        try {
            $dataOutputStream = [StreamUtil]::getInstance_0().get_3($dataInputStream, $dataOutputStream, [sbyte[]]::new(16384))
            $dataOutputStream.flush_0()
        } finally {
            [StreamUtil]::getInstance_0().close_1($dataOutputStream)
            [StreamUtil]::getInstance_0().close_1($dataInputStream)
        }
    }
    [object] fixPath_4($file, $path, $realPath, $cloud) {
        $beginIndex = [JR]::i32($file.getPath_0().indexOf_1($cloud) + $cloud.length_0())
        $endIndex = $file.getPath_0().indexOf_1($file.getName_0())
        $fixedPathString = ($realPath.toFileSystemString_0() + $file.getPath_0().substring_2($beginIndex, $endIndex))
        $fixedPath = [AbPath]::new().jinit_AbPath_2($fixedPathString, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.directory.create_1($fixedPath)
        $string = $fixedPath.toFileSystemString_0()
        if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
            $this.logUtil.putF_3($string, $this, 'fixPath')
        }
        $outPath = [AbPath]::new().jinit_AbPath_2($string, $file.getName_0())
        return $outPath
        return $null
    }
    [void] copyToCloud_4([object]$file, [object]$path, [object]$realPath, [string]$cloud) {
        $this.copyToCloud_6($file, $path, $realPath, $cloud, $false, $false)
    }
    [void] copyToCloud_6($file, $path, $realPath, $cloud, $overwriteNewer, $overwriteAll) {
        try {
            $outPath = $this.fixPath_4($file, $path, $realPath, $cloud)
            $outFile = [AbFile]::createAbFileFromAbPath_1($outPath)
            if ((-not $this.copyPrepare_4($file, $outFile, $overwriteNewer, $overwriteAll))) {
                return
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('Out File: ')
                    $stringBuffer.append_1($outFile.getPath_0())
                    $stringBuffer.append_1(' In File: ')
                    $stringBuffer.append_1($file.getPath_0())
                    $stringBuffer.append_1(' to cloud.')
                    $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyToCloud')
                }
            }
            $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($outFile)
            $fileInputStream = [AbFileLocalInputStream]::new().jinit_AbFileLocalInputStream_1($file)
            $this.copy_2($fileInputStream, $dataOutputStream)
        } catch {
            $jcaughtN74916 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74916, [Exception])) {
                $e = $jcaughtN74916
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILEERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Error Copying File File: ')
                $stringBuffer.append_1($file.toString_0())
                $stringBuffer.append_1(' to cloud.')
                $this.logUtil.put_4($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyToCloud', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN74916
            }
        }
    }
    [void] copyToCloud_2($file, $outFile) {
        $this.copyToCloud_4($file, $outFile, $false, $false)
    }
    [void] copyToCloud_4([object]$file, [object]$outFile, [bool]$overwriteNewer, [bool]$overwriteAll) {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ((-not $this.copyPrepare_4($file, $outFile, $overwriteNewer, $overwriteAll))) {
                return
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1('Out File: ')
                    $stringBuffer.append_1($outFile.getPath_0())
                    $stringBuffer.append_1(' In File: ')
                    $stringBuffer.append_1($file.getPath_0())
                    $stringBuffer.append_1(' to cloud.')
                    $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyToCloud')
                }
            }
            $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($outFile)
            $fileInputStream = [AbFileLocalInputStream]::new().jinit_AbFileLocalInputStream_1($file)
            $this.copy_2($fileInputStream, $dataOutputStream)
        } catch {
            $jcaughtN76131 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76131, [Exception])) {
                $e = $jcaughtN76131
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILEERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Error Copying File File: ')
                $stringBuffer.append_1($file.toString_0())
                $stringBuffer.append_1(' to cloud.')
                $this.logUtil.put_4($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyToCloud', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN76131
            }
        }
    }
    [object] copyPrepare_4($fromFile, $toFile, $overwriteNewer, $overwriteAll) {
        if ($toFile.exists_0()) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ($overwriteAll) {
                if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1('Overwriting File: ')
                    $stringBuffer.append_1($toFile.getPath_0())
                    $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyFile')
                }
                $toFile.delete_0()
                $toFile.createNewFile_0()
            } elseif ((($toFile.lastModified_0() -lt $fromFile.lastModified_0()) -and $overwriteNewer)) {
                if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1('Newer by: ')
                    $stringBuffer.appendlong_1([JR]::i64($fromFile.lastModified_0() - $toFile.lastModified_0()))
                    $stringBuffer.append_1('ms ')
                    $stringBuffer.append_1('Copying File: ')
                    $stringBuffer.append_1($toFile.getPath_0())
                    $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyFile')
                }
                $toFile.delete_0()
                $toFile.createNewFile_0()
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1('File Already Exists')
                    if ($overwriteNewer) {
                        $stringBuffer.append_1(' And Is Not Older')
                    } else {
                        $stringBuffer.append_1(' And Not A In Overwrite Mode')
                    }
                    $stringBuffer.append_1([CommonLabels]::getInstance_0().COLON_SEP)
                    $stringBuffer.append_1($toFile.getPath_0())
                    $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyFile')
                }
                return $false
            }
        } else {
            $toFile.createNewFile_0()
        }
        return $true
        return $null
    }
    [void] copyFile_2($fromFile, $toFile) {
        $this.copyFile_4($fromFile, $toFile, $false, $false)
    }
    [void] copyFile_4($fromFile, $toFile, $overwriteNewer, $overwriteAll) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Copying ')
                $stringBuffer.appendlong_1([long]($fromFile.length_0()))
                $stringBuffer.append_1(' bytes from File: ')
                $stringBuffer.append_1($fromFile.getPath_0())
                $stringBuffer.append_1(' to: ')
                $stringBuffer.append_1($toFile.getPath_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyFile')
            }
            if ((-not $this.copyPrepare_4($fromFile, $toFile, $overwriteNewer, $overwriteAll))) {
                return
            }
            $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($toFile)
            $fileInputStream = [AbFileInputStream]::createFromAbFile_1($fromFile)
            $this.copy_2($fileInputStream, $dataOutputStream)
        } catch {
            $jcaughtN78517 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78517, [Exception])) {
                $e = $jcaughtN78517
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILEERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Error Copying File fromFile: ')
                $stringBuffer.append_1($fromFile.toString_0())
                $stringBuffer.append_1(' to: ')
                $stringBuffer.append_1($toFile.toString_0())
                $this.logUtil.put_4($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyFile', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN78517
            }
        }
    }
    static [object] getNewDirectory_1($fromFile) {
        $newDirectory = $fromFile.getPath_0()
        $separatorChar = [FilePathData]::getInstance_0().PATH_START
        if ([AbIOSystem]::getInstance_0().isType_1('com.vobject.appengine.java.io')) {
            $separatorChar = [AbPathData]::getInstance_0().SEPARATOR
        }
        $lastIndex = $newDirectory.lastIndexOf_1($separatorChar)
        if (($lastIndex -ge $newDirectory.length_0())) {
            $newDirectory = $newDirectory.substring_2(0, [JR]::i32($newDirectory.length_0() - 1))
            $lastIndex = $newDirectory.lastIndexOf_1($separatorChar)
        }
        return $newDirectory.substring_2($lastIndex, $newDirectory.length_0())
        return $null
    }
    [void] copyDirectoryPortion_6($fromDirectoryAbPath, $toDirectoryAbPath, $overwriteNewer, $overwriteAll, $current, $total) {
        $file = [AbFile]::createAbFileFromAbPath_1($fromDirectoryAbPath)
        if ((-not $file.isDirectory_0())) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Not a directory: ' + $file.getPath_0())))
        }
        $fileList = $this.directory.search_2($file, $true)
        $size = $fileList.size_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Searched: ')
        $stringBuffer.append_1($file.getPath_0())
        $stringBuffer.append_1(' Total: ')
        $stringBuffer.appendint_1($size)
        $portion = [JR]::i32([JR]::idiv($size, $total) + 1)
        $start = [JR]::imul($portion, $current)
        $end = [JR]::i32($start + $portion)
        if (($end -gt $size)) {
            $end = $size
        }
        $stringBuffer.append_1(' Section: ')
        $stringBuffer.appendint_1($start)
        $stringBuffer.append_1(' - ')
        $stringBuffer.appendint_1($end)
        if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
            $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copySomeFilesToDirectory()')
        }
        $nextFile = $null
        $index = $start
        for (; ($index -lt $end); $index++) {
            $nextFile = $fileList.get_1($index)
            if ($nextFile.isDirectory_0()) {
            } else {
                $path = [AbPath]::new().jinit_AbPath_2($nextFile.getPath_0(), [StringUtil]::getInstance_0().EMPTY_STRING).getPath_0()
                $beginIndex = $fromDirectoryAbPath.getPath_0().length_0()
                if (($path.indexOf_1([URLGLOBALS]::getWebappPath_0()) -lt 0)) {
                    $beginIndex = [JR]::i32($beginIndex - [AbPath]::new().jinit_AbPath_2([URLGLOBALS]::getWebappPath_0(), [StringUtil]::getInstance_0().EMPTY_STRING).getPath_0().length_0())
                }
                $newPath = ($toDirectoryAbPath.toFileSystemString_0() + $path.substring_1($beginIndex))
                $toFile = [AbFile]::createAbFileFromAbPath_1([AbPath]::new().jinit_AbPath_2($newPath, [StringUtil]::getInstance_0().EMPTY_STRING))
                $this.copyFile_4($nextFile, $toFile, $overwriteNewer, $overwriteAll)
            }
        }
    }
    [void] copyDirectory_2($fromFile, $to) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Copying Directory from: ')
                $stringBuffer.append_1($fromFile.getPath_0())
                $stringBuffer.append_1(' to: ')
                $stringBuffer.append_1($to.getPath_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyDirectory')
            }
            $newDirectory = [FileUtil]::getNewDirectory_1($fromFile)
            $newDirectoryAbPath = [AbPath]::new().jinit_AbPath_2((($to.getPath_0() + [AbPathData]::getInstance_0().SEPARATOR) + $newDirectory), [StringUtil]::getInstance_0().EMPTY_STRING)
            if ((-not $this.directory.create_1($newDirectoryAbPath))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Failed to create directory: ' + [JR]::str($newDirectoryAbPath))))
            }
            $fileArray = [FileWrapperUtil]::wrapFiles_1($fromFile.listFiles_0())
            $size = $fileArray.Length
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Copying ')
                $stringBuffer.appendint_1($size)
                $stringBuffer.append_1(' files from: ')
                $stringBuffer.append_1($fromFile.getPath_0())
                $stringBuffer.append_1(' to: ')
                $stringBuffer.append_1($to.getPath_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyDirectory')
            }
            $file = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $file = $fileArray[$index]
                if ($file.isFile_0()) {
                    $this.copyFile_2($file, [AbFile]::createAbFilePathAndName_2($newDirectoryAbPath.toString_0(), $file.getName_0()))
                } elseif ($file.isDirectory_0()) {
                    $this.copyDirectory_2($file, [AbFile]::createAbFileFromAbPath_1($newDirectoryAbPath))
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('File Copy Error'))
                }
            }
        } catch {
            $jcaughtN81751 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81751, [Exception])) {
                $e = $jcaughtN81751
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILEERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Error Copying Directory fromFile: ')
                $stringBuffer.append_1($fromFile.toString_0())
                $stringBuffer.append_1(' to: ')
                $stringBuffer.append_1($to.toString_0())
                $this.logUtil.put_4($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), 'copyDirectory', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN81751
            }
        }
    }
    [object] copy_2([object]$fromAbPath, [object]$to) {
        $COPY = 'copy'
        try {
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Copying AbPaths from: ')
                $stringBuffer.append_1($fromAbPath.toString_0())
                $stringBuffer.append_1(' to: ')
                $stringBuffer.append_1($to.toString_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), $COPY)
            }
            if (([JR]::isNull($fromAbPath))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Cannot Copy From A Null Location'))
            }
            if (([JR]::isNull($to))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Cannot Copy To A Null Location'))
            }
            $fromLocationFile = [AbFile]::createAbFileFromAbPath_1($fromAbPath)
            $toLocationFile = [AbFile]::createAbFileFromAbPath_1($to)
            if ($fromLocationFile.isFile_0()) {
                if ($toLocationFile.isDirectory_0()) {
                    $file = [AbFile]::createAbFileWithChild_2($toLocationFile, $fromLocationFile.getName_0())
                    $this.copyFile_2($fromLocationFile, $file)
                    if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                        $stringBuffer.append_1('Copied file=')
                        $stringBuffer.append_1($fromLocationFile.getName_0())
                        $stringBuffer.append_1(' from: ')
                        $stringBuffer.append_1($fromLocationFile.getPath_0())
                        $stringBuffer.append_1(' to: ')
                        $stringBuffer.append_1($toLocationFile.getPath_0())
                        $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), $COPY)
                    }
                } else {
                    $this.copyFile_2($fromLocationFile, $toLocationFile)
                    if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                        $stringBuffer.append_1('Copied file with new name ')
                        $stringBuffer.append_1(' from: ')
                        $stringBuffer.append_1($fromLocationFile.getPath_0())
                        $stringBuffer.append_1(' to: ')
                        $stringBuffer.append_1($toLocationFile.getPath_0())
                        $this.logUtil.putF_3($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), $COPY)
                    }
                }
            } elseif (($fromLocationFile.isDirectory_0() -and $toLocationFile.isDirectory_0())) {
                if (([JR]::eq($fromAbPath.toFileSystemString_0().charAt_1([JR]::i32($fromAbPath.toFileSystemString_0().length_0() - 1)), [File]::separatorChar))) {
                    if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                        $this.logUtil.putF_3('Copying subdirectories', [FileUtil]::getInstance_0(), $COPY)
                    }
                    $fileArray = [FileWrapperUtil]::wrapFiles_1($fromLocationFile.listFiles_0())
                    $index = 0
                    for (; ($index -lt $fileArray.Length); $index++) {
                        $file = $fileArray[$index]
                        if ($file.isFile_0()) {
                            $aFile = [AbFile]::createAbFileWithChild_2($toLocationFile, $file.getName_0())
                            $this.copyFile_2($file, $aFile)
                        } elseif ($file.isDirectory_0()) {
                            $this.copyDirectory_2($file, $toLocationFile)
                        } else {
                            throw [JR]::throwable([Exception]::new().jinit_Exception_1('File Copy Error'))
                        }
                    }
                    if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                        $this.logUtil.putF_3('Copied subdirectories', [FileUtil]::getInstance_0(), $COPY)
                    }
                } else {
                    if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                        $this.logUtil.putF_3('Copyinhg directory', [FileUtil]::getInstance_0(), $COPY)
                    }
                    $this.copyDirectory_2($fromLocationFile, $toLocationFile)
                    if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILE)) {
                        $this.logUtil.putF_3('Copied directory', [FileUtil]::getInstance_0(), $COPY)
                    }
                }
            }
            return $true
        } catch {
            $jcaughtN83621 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83621, [Exception])) {
                $e = $jcaughtN83621
            if ([LogConfigTypes]::LOGGING.contains_1($this.logConfigTypeFactory.FILEERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Error Copying fromAbPath: ')
                $stringBuffer.append_1($fromAbPath.toString_0())
                $stringBuffer.append_1(' to: ')
                $stringBuffer.append_1($to.toString_0())
                $this.logUtil.put_4($stringBuffer.toString_0(), [FileUtil]::getInstance_0(), $COPY, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN83621
            }
        }
        return $null
    }
    [object] shouldSkip_2($file, $skipFiles) {
        $size = $skipFiles.Length
        $skipFile = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $skipFile = $skipFiles[$index]
            if (($file.getPath_0().compareTo_1($skipFile) -eq 0)) {
                return $true
            }
        }
        return $false
        return $null
    }
    [void] write_2([string]$filePath, [string]$string) {
        $dataOutputStream = $null
        try {
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.WRITE_LABEL).append_1($filePath).append_1($this.DATA_LABEL).append_1($string).toString_0(), $this, $this.WRITE_METHOD)
            $fileInputStreamFactory = [FileStreamFactory]::getInstance_0()
            $fileOutputStream = $fileInputStreamFactory.getFileOutputStreamInstance_2([StringUtil]::getInstance_0().EMPTY_STRING, $filePath)
            $dataOutputStream = [AbDataOutputStream]::new().jinit_AbDataOutputStream_1($fileOutputStream)
            $dataOutputStream.write_3($string.getBytes_0(), 0, $string.length_0())
            $dataOutputStream.flush_0()
        } finally {
            [StreamUtil]::getInstance_0().close_1($dataOutputStream)
        }
    }
    [object] loadFileAsList_3($file, $max, $byteArray1) {
        return [FileUtil2]::getInstance_0().loadFileAsList_3($file, $max, $byteArray1)
        return $null
    }
}


