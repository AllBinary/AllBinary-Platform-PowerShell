# Generated Code Do Not Modify
# package admin.taghelpers

class CustomItemsHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_CustomItemsHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CustomItemsHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_CustomItemsHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] create_0() {
        try {
            $success = [CustomItemsEntityFactory]::getInstance_0().getCustomItemsEntityInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN69847 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69847, [Exception])) {
                $e = $jcaughtN69847
            $error_ = 'Failed to create table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN69847
            }
        }
        return $null
    }
    [object] drop_0() {
        try {
            $success = [CustomItemsEntityFactory]::getInstance_0().getCustomItemsEntityInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN70258 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70258, [Exception])) {
                $e = $jcaughtN70258
            $error_ = 'Failed to drop pricing tables'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN70258
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([CustomItemsEntityFactory]::getInstance_0().getCustomItemsEntityInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN70699 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70699, [Exception])) {
                $e = $jcaughtN70699
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70699
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Backup Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([CustomItemsEntityFactory]::getInstance_0().getCustomItemsEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN71185 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71185, [Exception])) {
                $e = $jcaughtN71185
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71185
            }
        }
        return $null
    }
}


