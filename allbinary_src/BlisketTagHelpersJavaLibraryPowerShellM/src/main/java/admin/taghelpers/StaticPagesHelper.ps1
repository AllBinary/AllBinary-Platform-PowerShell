# Generated Code Do Not Modify
# package admin.taghelpers

class StaticPagesHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_StaticPagesHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StaticPagesHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_StaticPagesHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            $success = [StaticPagesEntityFactory]::getInstance_0().getStaticPagesEntityInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN69839 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69839, [Exception])) {
                $e = $jcaughtN69839
            $error_ = 'Failed to drop staticpages table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN69839
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [StaticPagesEntityFactory]::getInstance_0().getStaticPagesEntityInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN70280 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70280, [Exception])) {
                $e = $jcaughtN70280
            $error_ = 'Failed to create new staticpage table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70280
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([StaticPagesEntityFactory]::getInstance_0().getStaticPagesEntityInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN70691 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70691, [Exception])) {
                $e = $jcaughtN70691
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70691
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([StaticPagesEntityFactory]::getInstance_0().getStaticPagesEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN71167 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71167, [Exception])) {
                $e = $jcaughtN71167
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71167
            }
        }
        return $null
    }
}


