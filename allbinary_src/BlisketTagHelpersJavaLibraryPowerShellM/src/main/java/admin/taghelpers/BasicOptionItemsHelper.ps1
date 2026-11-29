# Generated Code Do Not Modify
# package admin.taghelpers

class BasicOptionItemsHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_BasicOptionItemsHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicOptionItemsHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_BasicOptionItemsHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] create_0() {
        try {
            $success = [BasicOptionItemsEntityFactory]::getInstance_0().getBasicOptionItemsEntityInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN72018 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72018, [Exception])) {
                $e = $jcaughtN72018
            $error_ = 'Failed to create table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72018
            }
        }
        return $null
    }
    [object] drop_0() {
        try {
            $success = [BasicOptionItemsEntityFactory]::getInstance_0().getBasicOptionItemsEntityInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN72429 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72429, [Exception])) {
                $e = $jcaughtN72429
            $error_ = 'Failed to drop pricing tables'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN72429
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $basicOptionItemsEntity = [BasicOptionItemsEntityFactory]::getInstance_0().getBasicOptionItemsEntityInstance_0()
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2($basicOptionItemsEntity, $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN72870 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72870, [Exception])) {
                $e = $jcaughtN72870
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72870
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([BasicOptionItemsEntityFactory]::getInstance_0().getBasicOptionItemsEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN73398 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73398, [Exception])) {
                $e = $jcaughtN73398
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73398
            }
        }
        return $null
    }
}


