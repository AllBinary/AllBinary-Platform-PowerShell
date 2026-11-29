# Generated Code Do Not Modify
# package admin.taghelpers

class OrderItemsHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_OrderItemsHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderItemsHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_OrderItemsHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            $success = [OrderItemsEntityFactory]::getInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN69850 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69850, [Exception])) {
                $e = $jcaughtN69850
            $error_ = 'Failed to drop order history table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN69850
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [OrderItemsEntityFactory]::getInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN70283 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70283, [Exception])) {
                $e = $jcaughtN70283
            $error_ = 'Failed to create new order history table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70283
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([OrderItemsEntityFactory]::getInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN70686 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70686, [Exception])) {
                $e = $jcaughtN70686
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70686
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([OrderItemsEntityFactory]::getInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN71164 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71164, [Exception])) {
                $e = $jcaughtN71164
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71164
            }
        }
        return $null
    }
}


