# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentTransactionHelper : BasicTable {
    [object] $logUtil = $null
    [object] $portion = $null

    [void] initFields_PaymentTransactionHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentTransactionHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_PaymentTransactionHelper()
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [object] drop_0() {
        try {
            $success = [TransactionEntity]::new().jinit_TransactionEntity_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN71749 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71749, [Exception])) {
                $e = $jcaughtN71749
            $error_ = 'Failed to drop payment transaction result table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN71749
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [TransactionEntity]::new().jinit_TransactionEntity_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN72178 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72178, [Exception])) {
                $e = $jcaughtN72178
            $error_ = 'Failed to create payment transaction result table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72178
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([TransactionEntity]::new().jinit_TransactionEntity_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN72577 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72577, [Exception])) {
                $e = $jcaughtN72577
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72577
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([TransactionEntity]::new().jinit_TransactionEntity_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN73048 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73048, [Exception])) {
                $e = $jcaughtN73048
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73048
            }
        }
        return $null
    }
}


