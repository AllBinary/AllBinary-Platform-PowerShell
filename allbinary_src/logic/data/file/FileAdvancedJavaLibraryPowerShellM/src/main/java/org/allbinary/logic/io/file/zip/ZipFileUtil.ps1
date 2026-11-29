# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.zip

class ZipFileUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $instance = $null

    static ZipFileUtil() {
        [ZipFileUtil]::instance = [ZipFileUtil]::new().jinit_ZipFileUtil_0()
    }

    [void] initFields_ZipFileUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_ZipFileUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ZipFileUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ZipFileUtil]::instance
        return $null
    }
    [void] create_2($outFilename, $fileBasicArrayList) {
        try {
            $zipFile = [AbFile]::createAbFile_1($outFilename)
            if ($zipFile.exists_0()) {
                $zipFile.delete_0()
            }
            $zipFile.createNewFile_0()
            $outputStream = [ZipOutputStream]::new().jinit_ZipOutputStream_1([AbFileOutputStream]::createFromAbFile_1($zipFile))
            $streamUtil = [StreamUtil]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $byteArray = [sbyte[]]::new(16384)
            $fileInputStream = $null
            $size = $fileBasicArrayList.size_0()
            $current = 0
            $i = 0
            for (; ($i -lt $size); $i++) {
                $file = $fileBasicArrayList.get_1($i)
                if ($file.isDirectory_0()) {
                } elseif ($file.isFile_0()) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.appendint_1($current)
                    $stringBuffer.append_1(' Creating Zip File Entry: ')
                    $stringBuffer.append_1($file.getPath_0())
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'create()')
                    try {
                        $fileInputStream = [AbFileInputStream]::createFromAbFile_1($file)
                        $outputStream.putNextEntry_1([ZipEntry]::new().jinit_ZipEntry_1($file.getPath_0()))
                        $streamUtil.get_3($fileInputStream, $outputStream, $byteArray)
                        $outputStream.closeEntry_0()
                        $streamUtil.close_1($fileInputStream)
                    } catch {
                        $jcaughtN72774 = [JR]::caught($_)
                        if ([JR]::instanceOf($jcaughtN72774, [Exception])) {
                            $e = $jcaughtN72774
                        $this.logUtil.putF_3(('Skipping File (Probably Local): ' + $file.getPath_0()), $this, 'create()')
                        } else {
                            throw $jcaughtN72774
                        }
                    }
                }
                $current++
            }
            $streamUtil.close_1($outputStream)
        } catch {
            $jcaughtN72006 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72006, [Exception])) {
                $e = $jcaughtN72006
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create', $e)
            } else {
                throw $jcaughtN72006
            }
        }
    }
    [void] unzip_3($path, $zipFile, $fileName) {
        $buffer = [sbyte[]]::new(16384)
        $inputStream = $null
        try {
            $inputStream = [ZipInputStream]::new().jinit_ZipInputStream_1([AbFileInputStream]::createFromAbFile_1($zipFile))
            $zipEntry = $null
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $fileUtil = [FileUtil]::getInstance_0()
            while ((-not [JR]::isNull((($zipEntry = $inputStream.getNextEntry_0()))))) {
                $entryName = $zipEntry.getName_0()
                if ($zipEntry.isDirectory_0()) {
                } else {
                    $entryFile = [AbFile]::createAbFile_1(($path + $entryName))
                    $stringBuffer.delete_2(0, $stringBuffer.length_0())
                    $stringBuffer.append_1('ZipEntry Name: ')
                    $stringBuffer.append_1($entryName)
                    $stringBuffer.append_1(' isFile: ')
                    $stringBuffer.appendboolean_1($entryFile.isFile_0())
                    $stringBuffer.append_1(' isDirectory: ')
                    $stringBuffer.appendboolean_1($entryFile.isDirectory_0())
                    $stringBuffer.append_1(' getParent: ')
                    $stringBuffer.append_1($entryFile.getParent_0())
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'unzip')
                    $dataOutputStream = [DataOutputStreamFactory]::getInstance_0().getInstanceForAbFile_1($entryFile)
                    $fileUtil.write_3($inputStream, $dataOutputStream, $buffer)
                }
                $inputStream.closeEntry_0()
            }
        } finally {
            [StreamUtil]::getInstance_0().close_1($inputStream)
        }
    }
}


