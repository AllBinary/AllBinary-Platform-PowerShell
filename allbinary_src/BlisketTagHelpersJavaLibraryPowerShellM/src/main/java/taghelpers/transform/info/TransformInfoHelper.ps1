# Generated Code Do Not Modify
# package taghelpers.transform.info

class TransformInfoHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_TransformInfoHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_TransformInfoHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            return [TransformInfoEntityBuilder]::getInstance_0().dropTable_0()
        } catch {
            $jcaughtN69889 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69889, [Exception])) {
                $e = $jcaughtN69889
            $error_ = 'Failed to drop view info table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN69889
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            return [TransformInfoEntityBuilder]::getInstance_0().createTable_0()
        } catch {
            $jcaughtN70169 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70169, [Exception])) {
                $e = $jcaughtN70169
            $error_ = 'Failed to create view info table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70169
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([TransformInfoEntityBuilder]::getInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN70434 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70434, [Exception])) {
                $e = $jcaughtN70434
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70434
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Backup Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([TransformInfoEntityBuilder]::getInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN70912 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70912, [Exception])) {
                $e = $jcaughtN70912
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70912
            }
        }
        return $null
    }
}


