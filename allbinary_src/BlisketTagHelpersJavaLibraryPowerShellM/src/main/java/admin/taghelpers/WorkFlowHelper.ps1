# Generated Code Do Not Modify
# package admin.taghelpers

class WorkFlowHelper : BasicTable {
    [object] $logUtil = $null
    [object] $hashMap = $null
    [object] $pageContext = $null
    [object] $portion = $null

    [void] initFields_WorkFlowHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_WorkFlowHelper_2($hashMap_l, $pageContext_l) {
        $this.jinit_BasicTable_0()
        $this.initFields_WorkFlowHelper()
        $this.hashMap = $hashMap_l
        $this.pageContext = $pageContext_l
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap_l)
        return $this
    }
    [object] drop_0() {
        try {
            return [WorkFlowEntityFactory]::getInstance_0().create2_0().dropTable_0()
        } catch {
            $jcaughtN70006 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70006, [Exception])) {
                $e = $jcaughtN70006
            $error_ = 'Failed to drop view info table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN70006
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            return [WorkFlowEntityFactory]::getInstance_0().create2_0().createTable_0()
        } catch {
            $jcaughtN70294 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70294, [Exception])) {
                $e = $jcaughtN70294
            $error_ = 'Failed to create workflow table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70294
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([WorkFlowEntityFactory]::getInstance_0().create2_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN70567 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70567, [Exception])) {
                $e = $jcaughtN70567
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70567
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([WorkFlowEntityFactory]::getInstance_0().create2_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN71053 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71053, [Exception])) {
                $e = $jcaughtN71053
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71053
            }
        }
        return $null
    }
}


