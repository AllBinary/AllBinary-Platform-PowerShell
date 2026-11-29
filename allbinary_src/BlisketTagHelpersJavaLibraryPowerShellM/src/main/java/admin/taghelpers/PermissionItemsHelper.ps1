# Generated Code Do Not Modify
# package admin.taghelpers

class PermissionItemsHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_PermissionItemsHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PermissionItemsHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_PermissionItemsHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] create_0() {
        try {
            $success = [PermissionItemsEntityFactory]::getInstance_0().getPermissionItemsEntityInstance_0().createTable_0()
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
            $success = [PermissionItemsEntityFactory]::getInstance_0().getPermissionItemsEntityInstance_0().dropTable_0()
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
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([PermissionItemsEntityFactory]::getInstance_0().getPermissionItemsEntityInstance_0(), $this.portion)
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
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([PermissionItemsEntityFactory]::getInstance_0().getPermissionItemsEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN71192 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71192, [Exception])) {
                $e = $jcaughtN71192
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71192
            }
        }
        return $null
    }
}


