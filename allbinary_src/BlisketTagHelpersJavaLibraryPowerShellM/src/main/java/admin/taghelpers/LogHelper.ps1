# Generated Code Do Not Modify
# package admin.taghelpers

class LogHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_LogHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_LogHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_LogHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            return [LogTableEntityFactory]::getInstance_0().getLogTableEntityInstance_0().dropTable_0()
        } catch {
            $jcaughtN71796 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71796, [Exception])) {
                $e = $jcaughtN71796
            $error_ = 'Failed to drop log table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN71796
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            return [LogTableEntityFactory]::getInstance_0().getLogTableEntityInstance_0().createTable_0()
        } catch {
            $jcaughtN72084 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72084, [Exception])) {
                $e = $jcaughtN72084
            $error_ = 'Failed to create new log table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72084
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $logTableEntity = [LogTableEntityFactory]::getInstance_0().getLogTableEntityInstance_0()
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2($logTableEntity, $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN72357 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72357, [Exception])) {
                $e = $jcaughtN72357
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72357
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Backup Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([LogTableEntityFactory]::getInstance_0().getLogTableEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN72885 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72885, [Exception])) {
                $e = $jcaughtN72885
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72885
            }
        }
        return $null
    }
}


