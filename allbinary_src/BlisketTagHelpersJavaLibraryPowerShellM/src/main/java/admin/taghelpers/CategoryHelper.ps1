# Generated Code Do Not Modify
# package admin.taghelpers

class CategoryHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_CategoryHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_CategoryHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            $success = [CategoryEntityFactory]::getInstance_0().getCategoryEntityInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN69831 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69831, [Exception])) {
                $e = $jcaughtN69831
            $error_ = 'Failed to drop Category table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN69831
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [CategoryEntityFactory]::getInstance_0().getCategoryEntityInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN70272 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70272, [Exception])) {
                $e = $jcaughtN70272
            $error_ = 'Failed to create new Category table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70272
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([CategoryEntityFactory]::getInstance_0().getCategoryEntityInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN70683 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70683, [Exception])) {
                $e = $jcaughtN70683
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70683
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([CategoryEntityFactory]::getInstance_0().getCategoryEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN71169 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71169, [Exception])) {
                $e = $jcaughtN71169
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71169
            }
        }
        return $null
    }
}


