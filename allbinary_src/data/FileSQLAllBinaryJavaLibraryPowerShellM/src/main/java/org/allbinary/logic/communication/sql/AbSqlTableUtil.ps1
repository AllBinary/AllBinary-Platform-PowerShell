# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

class AbSqlTableUtil : JObject {
    [object] $logUtil = $null
    [object] $EXTENSION = $null
    [object] $END = $null
    [object] $SAVING_BACKUP_PATH = $null
    [object] $FILE_LABEL = $null
    [object] $METHOD_RESTORE_TABLE = $null
    [object] $METHOD_BACKUP_TABLE = $null
    [object] $METHOD_BACKUP_FILE = $null
    [object] $METHOD_GET_OUTPUT_STREAM = $null
    [object] $TABLE_CREATION_SUCCESS = $null
    [object] $DROPPED_SUCCESS = $null
    [object] $SAVING = $null
    [object] $APPENDING = $null
    [object] $TABLE_LABEL = $null
    [object] $BACKUP_SUCCESS = $null
    [object] $ERROR_CREATING = $null
    [object] $TOTAL_LABEL = $null
    [object] $SECTION_LABEL = $null
    [object] $DASH = $null
    [object] $PORTION_RESTORED = $null
    [object] $specialCharArray = $null
    [object] $NEW_LINE = $null
    [object] $stringUtil = $null
    [object] $commonStrings = $null
    [object] $commonSeps = $null
    [object] $sqlStrings = $null
    static [object] $instance = $null

    static AbSqlTableUtil() {
        [AbSqlTableUtil]::instance = [AbSqlTableUtil]::new().jinit_AbSqlTableUtil_0()
    }

    [void] initFields_AbSqlTableUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.EXTENSION = '.adb'
        $this.END = "')`n"
        $this.SAVING_BACKUP_PATH = 'Saving Backup: Path: '
        $this.FILE_LABEL = ' File: '
        $this.METHOD_RESTORE_TABLE = 'restoreTable()'
        $this.METHOD_BACKUP_TABLE = 'backupTable()'
        $this.METHOD_BACKUP_FILE = 'backupFile()'
        $this.METHOD_GET_OUTPUT_STREAM = 'getOutputStream()'
        $this.TABLE_CREATION_SUCCESS = 'Table Creation Successful: '
        $this.DROPPED_SUCCESS = ' Dropped Successfully'
        $this.SAVING = 'Saving: '
        $this.APPENDING = 'Appending: '
        $this.TABLE_LABEL = 'Table: '
        $this.BACKUP_SUCCESS = ' Backup Success'
        $this.ERROR_CREATING = 'Error Creating: '
        $this.TOTAL_LABEL = ' Total: '
        $this.SECTION_LABEL = ' Section: '
        $this.DASH = ' - '
        $this.PORTION_RESTORED = ' Portion Restored'
        $this.specialCharArray = [int[]]@(10, 12, 13)
        $this.NEW_LINE = "\n"
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.sqlStrings = [SqlStrings]::getInstance_0()
    }

    [object] jinit_AbSqlTableUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbSqlTableUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AbSqlTableUtil]::instance
        return $null
    }
    [object] getOutputStream_2($backupPath, $tableName) {
        try {
            $fileName = ($tableName + $this.EXTENSION)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3(($this.SAVING + $tableName), $this, $this.METHOD_GET_OUTPUT_STREAM)
            }
            $backupFilePath = [AbPath]::new().jinit_AbPath_2($backupPath, $fileName)
            $backupFile = [AbFile]::createAbFile_1($backupFilePath)
            if ($backupFile.exists_0()) {
                $this.backupFile_3($backupFilePath, $backupPath, $tableName)
                $backupFile.delete_0()
            }
            $backupFile.createNewFile_0()
            $outputStream = [AbFileOutputStream]::new().jinit_AbFileOutputStream_1($backupFile)
            return $outputStream
        } catch {
            $jcaughtN75106 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75106, [Exception])) {
                $e = $jcaughtN75106
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4('Create File', $this, $this.METHOD_GET_OUTPUT_STREAM, $e)
            }
            return $null
            } else {
                throw $jcaughtN75106
            }
        }
        return $null
    }
    [object] backupFile_3($path, $backupPath, $tableName) {
        try {
            $calendar = [Calendar]::getInstance_0()
            $timeLong = $calendar.getTimeInMillis_0()
            $time = $timeLong.toString_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $fileName = ($tableName + $this.EXTENSION)
            $stringBuffer.append_1($backupPath)
            $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
            $stringBuffer.append_1($time)
            $backupAbPath = [AbPath]::new().jinit_AbPath_1($stringBuffer.toString_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($this.SAVING_BACKUP_PATH)
                $stringBuffer.append_1($backupAbPath.toFileSystemString_0())
                $stringBuffer.append_1($this.FILE_LABEL)
                $stringBuffer.append_1($fileName)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_BACKUP_FILE)
            }
            [Directory]::create_1($backupAbPath)
            $backupFileBak = [AbFile]::createAbFile_1($backupAbPath.toFileSystemString_0())
            $backupFileBak.createNewFile_0()
            [FileUtil]::getInstance_0().copy_2($path, $backupAbPath)
            return $true
        } catch {
            $jcaughtN75800 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75800, [Exception])) {
                $e = $jcaughtN75800
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.METHOD_BACKUP_FILE, $e)
            }
            return $false
            } else {
                throw $jcaughtN75800
            }
        }
        return $null
    }
    [object] convertNewLines_1($value) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $index = 0
        $lastIndex = 0
        while (($index -lt $value.length_0())) {
            $index = $value.indexOf_2($this.specialCharArray[0], $lastIndex)
            if (($index -ne [JR]::i32(-1))) {
                $nextLine = $value.substring_2($lastIndex, [JR]::i32($index - 1))
                $stringBuffer.append_1($nextLine)
                $stringBuffer.append_1($this.NEW_LINE)
                $lastIndex = [JR]::i32($index + 1)
            } else {
                break
            }
        }
        if (($lastIndex -lt $value.length_0())) {
            $stringBuffer.append_1($value.substring_2($lastIndex, $value.length_0()))
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] backupTable_1($abSqlTable) {
        $tableName = $abSqlTable.getTableName_0()
        try {
            $count = 0
            $sqlStatement = ($this.sqlStrings.SELECT_ALL_FROM + $tableName)
            $path = ([URLGLOBALS]::getMainPath_0() + [PATH_GLOBALS]::getInstance_0().BACKUP_PATH)
            if ((-not [Directory]::create_1([AbPath]::new().jinit_AbPath_1($path)))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(($this.ERROR_CREATING + $path), $this, $this.METHOD_BACKUP_TABLE)
                }
            }
            $rset = $abSqlTable.executeSQLStatement_1($sqlStatement)
            $rsmd = $rset.getMetaData_0()
            $colNum = $rsmd.getColumnCount_0()
            $QUERY_START = [StringBuilder]::new().jinit_StringBuilder_0().append_1($this.sqlStrings.INSERT_INTO).append_1($tableName).append_1($this.sqlStrings.VALUES).toString_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $outputStream = $this.getOutputStream_2($path, $tableName)
            while ($rset.next_0()) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($QUERY_START)
                $i = 1
                for (; ($i -lt $colNum); $i++) {
                    $value = $rset.getString_1($i)
                    $stringBuffer.append_1($this.convertNewLines_1($value))
                    $stringBuffer.append_1($this.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
                }
                $stringBuffer.append_1($rset.getString_1($colNum))
                $stringBuffer.append_1($this.END)
                $sqlStatementLine = $stringBuffer.toString_0()
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3(($this.APPENDING + $sqlStatementLine), $this, $this.METHOD_BACKUP_TABLE)
                }
                $outputStream.write_1($sqlStatementLine.getBytes_0())
            }
            [StreamUtil]::getInstance_0().close_1($outputStream)
            return (($this.TABLE_LABEL + $tableName) + $this.BACKUP_SUCCESS)
        } catch {
            $jcaughtN77578 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77578, [Exception])) {
                $e = $jcaughtN77578
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4("Backup Table Failed`nSQL Statement", $this, $this.METHOD_BACKUP_TABLE, $e)
            }
            return (($this.TABLE_LABEL + $tableName) + ' Backup Failed')
            } else {
                throw $jcaughtN77578
            }
        }
        return $null
    }
    [object] restoreTable_2($abSqlTable, $portion) {
        $tableName = $abSqlTable.getTableName_0()
        try {
            $path = ([URLGLOBALS]::getMainPath_0() + [PATH_GLOBALS]::getInstance_0().BACKUP_PATH)
            $current = $portion.getCurrent_0().intValue_0()
            if (($current -eq 0)) {
                if ([Directory]::create_1([AbPath]::new().jinit_AbPath_1($path))) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                        $this.logUtil.putF_3(($this.ERROR_CREATING + $path), $this, $this.METHOD_RESTORE_TABLE)
                    }
                }
            }
            $backupFile = [AbFile]::createAbFile_2($path, ($tableName + $this.EXTENSION))
            $bufferedLineReader = [BufferedLineReader]::new().jinit_BufferedLineReader_1($backupFile)
            $size = $bufferedLineReader.getSize_0()
            $section = [JR]::i64([JR]::ldiv($size, [long]($portion.getTotal_0().intValue_0())) + 1L)
            $start = [JR]::lmul($section, [long]($current))
            $end_l = [JR]::i64($start + $section)
            if (($end_l -gt $size)) {
                $end_l = $size
            }
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.TOTAL_LABEL)
            $stringBuffer.append_1($size)
            $stringBuffer.append_1($this.SECTION_LABEL)
            $stringBuffer.append_1($start)
            $stringBuffer.append_1($this.DASH)
            $stringBuffer.append_1($end_l)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.METHOD_RESTORE_TABLE)
            }
            $bufferedLineReader.readUpToLines_1($start)
            $line = $this.stringUtil.EMPTY_STRING
            while ((([long]($bufferedLineReader.getCurrent_0()) -lt $end_l) -and $bufferedLineReader.ready_0())) {
                $line = $bufferedLineReader.readLine_0()
                if (($line.length_0() -gt 1)) {
                    $abSqlTable.executeSQLStatement_1($line)
                }
            }
            $stringBuffer.append_1($this.commonSeps.SPACE)
            $stringBuffer.append_1($this.TABLE_LABEL)
            $stringBuffer.append_1($tableName)
            $stringBuffer.append_1($this.PORTION_RESTORED)
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN79282 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79282, [Exception])) {
                $e = $jcaughtN79282
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $this.logUtil.put_4("Restore Table Failed`nSQL Statement", $this, $this.METHOD_RESTORE_TABLE, $e)
            }
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.TABLE_LABEL)
            $stringBuffer.append_1($tableName)
            $stringBuffer.append_1(' Restoration Failed')
            return $stringBuffer.toString_0()
            } else {
                throw $jcaughtN79282
            }
        }
        return $null
    }
}


