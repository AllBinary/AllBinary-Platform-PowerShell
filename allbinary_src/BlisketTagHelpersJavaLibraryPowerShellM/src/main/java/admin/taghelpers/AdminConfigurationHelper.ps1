# Generated Code Do Not Modify
# package admin.taghelpers

class AdminConfigurationHelper : BasicTable {
    [object] $logUtil = $null

    [void] initFields_AdminConfigurationHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AdminConfigurationHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_AdminConfigurationHelper()
        return $this
    }
    [object] create_0() {
        try {
            $success = 'No Imp'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN68289 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68289, [Exception])) {
                $e = $jcaughtN68289
            $error_ = 'Failed to create table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN68289
            }
        }
        return $null
    }
    [object] drop_0() {
        try {
            $success = 'No Imp'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN68672 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68672, [Exception])) {
                $e = $jcaughtN68672
            $error_ = 'Failed to drop table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN68672
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'No Imp'
            return $success
        } catch {
            $jcaughtN69085 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69085, [Exception])) {
                $e = $jcaughtN69085
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN69085
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Backup Successful'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $success
        } catch {
            $jcaughtN69365 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69365, [Exception])) {
                $e = $jcaughtN69365
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN69365
            }
        }
        return $null
    }
}


