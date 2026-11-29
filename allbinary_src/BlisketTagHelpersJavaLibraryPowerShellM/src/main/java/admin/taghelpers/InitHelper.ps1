# Generated Code Do Not Modify
# package admin.taghelpers

class InitHelper : BasicTable {
    [object] $logUtil = $null

    [void] initFields_InitHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InitHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_InitHelper()
        return $this
    }
    [object] drop_0() {
        try {
            if ([InitInfoEntity]::new().jinit_InitInfoEntity_0().dropTable_0()) {
                return 'Table Dropped Successfully'
            } else {
                return 'Failed To Drop Table'
            }
        } catch {
            $jcaughtN70741 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70741, [Exception])) {
                $e = $jcaughtN70741
            $error_ = 'Failed to drop log table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN70741
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            return [InitInfoEntity]::new().jinit_InitInfoEntity_0().createTable_0()
        } catch {
            $jcaughtN71033 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71033, [Exception])) {
                $e = $jcaughtN71033
            $error_ = 'Failed to create new log table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71033
            }
        }
        return $null
    }
    [object] view_0() {
        try {
            $success = 'Fix Me'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'view()')
            }
            return $success
        } catch {
            $jcaughtN71294 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71294, [Exception])) {
                $e = $jcaughtN71294
            $error_ = 'Failed to view Log table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71294
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = 'Fix Me'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN71681 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71681, [Exception])) {
                $e = $jcaughtN71681
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71681
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = 'Fix Me'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN72099 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72099, [Exception])) {
                $e = $jcaughtN72099
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72099
            }
        }
        return $null
    }
}


