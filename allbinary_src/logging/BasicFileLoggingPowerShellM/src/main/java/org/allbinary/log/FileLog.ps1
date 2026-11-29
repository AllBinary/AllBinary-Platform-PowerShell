# Generated Code Do Not Modify
# package org.allbinary.log

class FileLog : JObject {
    static [object] $stringUtil = $null
    static [object] $logLength = 33000000
    static [object] $logPath = "g:\log\"
    static [object] $extension = $null
    static [object] $fileName = $null
    static [object] $backupFileName = $null
    static [object] $ORG_ALLBINARY = 'org.allbinary: '
    static [object] $firstTime = $true
    static [object] $logFile = $null
    static [object] $logFileBak = $null
    static [object] $fileOut = $null
    static [object] $backupIndex = 0

    static FileLog() {
        [FileLog]::stringUtil = [StringUtil]::getInstance_0()
        [FileLog]::extension = [JString]::newString_1('dat')
        [FileLog]::fileName = [JString]::newString_1(('log.' + [FileLog]::extension))
        [FileLog]::backupFileName = [FileLog]::fileName.concat_1('.bak')
        [FileLog]::logFile = [File]::new().jinit_File_2([FileLog]::logPath, [FileLog]::fileName)
    }

    [void] initFields_FileLog() {
    }
    [object] jinit_FileLog_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileLog()
        return $this
    }
    static [object] createLogFile_0() {
        try {
            [FileLog]::logFile = [File]::new().jinit_File_2([FileLog]::logPath, [FileLog]::fileName)
            if ((-not [FileLog]::firstTime)) {
                [FileLog]::fileOut = [BufferedWriter]::new().jinit_BufferedWriter_1([FileWriter]::new().jinit_FileWriter_1([FileLog]::logFile))
            } else {
                [FileLog]::firstTime = $false
                $raFile = [RandomAccessFile]::new().jinit_RandomAccessFile_2([FileLog]::logFile, 'rw')
                $raFile.seek_1($raFile.length_0())
                [FileLog]::fileOut = [BufferedWriter]::new().jinit_BufferedWriter_1([FileWriter]::new().jinit_FileWriter_1($raFile.getFD_0()))
            }
            $canWrite = [FileLog]::logFile.canWrite_0()
            return $canWrite
        } catch {
            $jcaughtN68466 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68466, [Exception])) {
                $e = $jcaughtN68466
            [JSystem]::out.println_1(('Error Creating Log: ' + [JR]::str($e)))
            return $false
            } else {
                throw $jcaughtN68466
            }
        }
        return $null
    }
    static [object] createLogFileBackup_0() {
        try {
            $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
            [FileLog]::logFileBak = [File]::new().jinit_File_2([FileLog]::logPath, $stringMaker.append_1([FileLog]::backupFileName).append_1([CommonSeps]::getInstance_0().PERIOD).appendint_1([FileLog]::backupIndex).toString_0())
            while ([FileLog]::logFileBak.isFile_0()) {
                [FileLog]::backupIndex++
                $stringMaker.delete_2(0, $stringMaker.length_0())
                [FileLog]::logFileBak = [File]::new().jinit_File_2([FileLog]::logPath, $stringMaker.append_1([FileLog]::backupFileName).append_1([CommonSeps]::getInstance_0().PERIOD).appendint_1([FileLog]::backupIndex).toString_0())
            }
            $line = ''
            $tmpOut = [BufferedWriter]::new().jinit_BufferedWriter_1([FileWriter]::new().jinit_FileWriter_1([FileLog]::logFileBak))
            $tmpIn = [BufferedReader]::new().jinit_BufferedReader_1([FileReader]::new().jinit_FileReader_1([FileLog]::logFile))
            while ($tmpIn.ready_0()) {
                $line = $tmpIn.readLine_0()
                $tmpOut.write_3($line, 0, $line.length_0())
                $tmpOut.newLine_0()
            }
            $tmpOut.flush_0()
            $tmpOut.close_0()
            $tmpIn.close_0()
            [FileLog]::logFile.delete_0()
            return $true
        } catch {
            $jcaughtN69008 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69008, [Exception])) {
                $e = $jcaughtN69008
            [JSystem]::out.println_1(('Error Creating Backup: ' + [JR]::str($e)))
            return $false
            } else {
                throw $jcaughtN69008
            }
        }
        return $null
    }
    static [object] put_3([string]$specialMessage, [object]$anyType, [string]$functionName) {
        return [FileLog]::put_4($specialMessage, $anyType, $functionName, $null)
        return $null
    }
    static [object] put_4([string]$specialMessage, [object]$anyType, [string]$functionName, [object]$exception) {
        try {
            if (([FileLog]::firstTime -eq $true)) {
                [FileLog]::createLogFileBackup_0()
                if (([FileLog]::createLogFile_0() -eq $false)) {
                    return [JString]::newString_1('Log File Creation Error')
                }
            }
            $length = [long]([FileLog]::logFile.length_0())
            if (($length -gt [FileLog]::logLength)) {
                if (((-not ([FileLog]::createLogFileBackup_0())) -or ([FileLog]::createLogFile_0() -eq $false))) {
                    return [JString]::newString_1('Couldn''t Create a Backup file')
                }
            }
            $className = [JString]::newString_1([FileLog]::stringUtil.NULL_STRING)
            if (([JR]::isNull($functionName))) {
                $functionName = [JString]::newString_1([FileLog]::stringUtil.NULL_STRING)
            }
            if (([JR]::isNull($specialMessage))) {
                $specialMessage = [JString]::newString_1([FileLog]::stringUtil.NULL_STRING)
            }
            if ((-not [JR]::isNull([JR]::getClass($anyType).getName_0()))) {
                $className = [JString]::newString_1([JR]::getClass($anyType).getName_0())
            }
            $message = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
            [FileLog]::fileOut.write_3($message, 0, $message.length_0())
            [FileLog]::fileOut.newLine_0()
            [FileLog]::fileOut.flush_0()
            return [JString]::newString_1(([FileLog]::ORG_ALLBINARY + $message))
        } catch {
            $jcaughtN70113 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70113, [Exception])) {
                $e = $jcaughtN70113
            return [JString]::newString_1(('Error: ' + [JR]::str($e)))
            } else {
                throw $jcaughtN70113
            }
        }
        return $null
    }
    static [object] put_3([string]$specialMessage, [string]$className, [string]$functionName) {
        return [FileLog]::put_4($specialMessage, $className, $functionName, $null)
        return $null
    }
    static [object] put_4([string]$specialMessage, [string]$className, [string]$functionName, [object]$exception) {
        try {
            if (([FileLog]::firstTime -eq $true)) {
                [FileLog]::createLogFileBackup_0()
                if (([FileLog]::createLogFile_0() -eq $false)) {
                    return [JString]::newString_1('Log File Creation Error')
                }
            }
            $length = [long]([FileLog]::logFile.length_0())
            if (($length -gt [FileLog]::logLength)) {
                if (((-not ([FileLog]::createLogFileBackup_0())) -or ([FileLog]::createLogFile_0() -eq $false))) {
                    return [JString]::newString_1('Couldn''t Create a Backup file')
                }
            }
            if (([JR]::isNull($functionName))) {
                $functionName = [JString]::newString_1([FileLog]::stringUtil.NULL_STRING)
            }
            if (([JR]::isNull($specialMessage))) {
                $specialMessage = [JString]::newString_1([FileLog]::stringUtil.NULL_STRING)
            }
            $message = [LogFormatUtil]::getInstance_0().get_4($className, $functionName, $specialMessage, $exception)
            [FileLog]::fileOut.write_3($message, 0, $message.length_0())
            [FileLog]::fileOut.newLine_0()
            [FileLog]::fileOut.flush_0()
            return [JString]::newString_1(([FileLog]::ORG_ALLBINARY + $message))
        } catch {
            $jcaughtN71288 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71288, [Exception])) {
                $e = $jcaughtN71288
            return [JString]::newString_1(('Error: ' + [JR]::str($e)))
            } else {
                throw $jcaughtN71288
            }
        }
        return $null
    }
    static [object] getFilePath_0() {
        return ([FileLog]::logPath + [FileLog]::fileName)
        return $null
    }
}


