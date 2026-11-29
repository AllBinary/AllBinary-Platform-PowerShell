# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentTransactionResultHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_PaymentTransactionResultHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentTransactionResultHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_PaymentTransactionResultHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            $success = [TransactionResultEntity]::new().jinit_TransactionResultEntity_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN71907 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71907, [Exception])) {
                $e = $jcaughtN71907
            $error_ = 'Failed to drop payment transaction result table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN71907
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [TransactionResultEntity]::new().jinit_TransactionResultEntity_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN72336 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72336, [Exception])) {
                $e = $jcaughtN72336
            $error_ = 'Failed to create payment transaction result table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72336
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([TransactionResultEntity]::new().jinit_TransactionResultEntity_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN72735 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72735, [Exception])) {
                $e = $jcaughtN72735
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72735
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([TransactionResultEntity]::new().jinit_TransactionResultEntity_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN73209 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73209, [Exception])) {
                $e = $jcaughtN73209
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73209
            }
        }
        return $null
    }
}


