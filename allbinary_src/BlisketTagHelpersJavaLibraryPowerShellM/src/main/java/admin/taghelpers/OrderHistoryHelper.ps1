# Generated Code Do Not Modify
# package admin.taghelpers

class OrderHistoryHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_OrderHistoryHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_OrderHistoryHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            $success = [OrderHistoryEntityFactory]::getInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN70829 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70829, [Exception])) {
                $e = $jcaughtN70829
            $error_ = 'Failed to drop order history table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN70829
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [OrderHistoryEntityFactory]::getInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN71262 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71262, [Exception])) {
                $e = $jcaughtN71262
            $error_ = 'Failed to create new order history table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71262
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([OrderHistoryEntityFactory]::getInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN71665 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71665, [Exception])) {
                $e = $jcaughtN71665
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71665
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([OrderHistoryEntityFactory]::getInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN72143 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72143, [Exception])) {
                $e = $jcaughtN72143
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72143
            }
        }
        return $null
    }
}


