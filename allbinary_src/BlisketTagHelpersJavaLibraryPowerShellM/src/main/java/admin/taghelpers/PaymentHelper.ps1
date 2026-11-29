# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentHelper : Table {
    [object] $logUtil = $null
    [object] $weblisketSession = $null
    [object] $request = $null
    [object] $value = $null
    [object] $portion = $null

    [void] initFields_PaymentHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentHelper_2($hashMap, $pageContext) {
        $this.jinit_Table_0()
        $this.initFields_PaymentHelper()
        $this.request = $pageContext.getRequest_0()
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext)
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.value = $this.request.getParameter_1('VALUE')
    }
    [object] insert_0() {
        try {
            $success = 'Successfully Added Payment'
            $paymentEntity = [PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0()
            $paymentInterface = [PaymentFactory]::getInstance_1($this.request)
            $paymentEntity.add_2($this.weblisketSession.getUserName_0(), $paymentInterface)
            $paymentEntity.setDefault_2($this.weblisketSession.getUserName_0(), $paymentEntity.getLastId_1($this.weblisketSession.getUserName_0()))
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'addPayment()')
            }
            return $success
        } catch {
            $jcaughtN89691 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89691, [Exception])) {
                $e = $jcaughtN89691
            $error_ = 'Failed to add Payment'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'addPayment()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN89691
            }
        }
        return $null
    }
    [object] select_0() {
        try {
            $success = 'Successfully Selected Payment'
            $paymentEntity = [PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0()
            $paymentEntity.setDefault_2($this.weblisketSession.getUserName_0(), $this.value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'selectPayment()')
            }
            return $success
        } catch {
            $jcaughtN90327 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90327, [Exception])) {
                $e = $jcaughtN90327
            $error_ = 'Failed to select Payment'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'selectPayment()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN90327
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $success = 'Successfully Removed Payment'
            $paymentEntity = [PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0()
            $paymentEntity.remove_2($this.weblisketSession.getUserName_0(), $this.value)
            $paymentInterface = $paymentEntity.getDefault_1($this.weblisketSession.getUserName_0())
            if (([JR]::isNull($paymentInterface))) {
                $paymentEntity.setDefault_2($this.weblisketSession.getUserName_0(), $paymentEntity.getLastId_1($this.weblisketSession.getUserName_0()))
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'removePayment()')
            }
            return $success
        } catch {
            $jcaughtN90829 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90829, [Exception])) {
                $e = $jcaughtN90829
            $error_ = 'Failed to remove Payment'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'removePayment()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN90829
            }
        }
        return $null
    }
    [object] drop_0() {
        try {
            $paymentEntity = [PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0()
            $success = $paymentEntity.dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN91518 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91518, [Exception])) {
                $e = $jcaughtN91518
            $error_ = 'Failed to drop Admin table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN91518
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $paymentEntity = [PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0()
            $success = $paymentEntity.createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN91994 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91994, [Exception])) {
                $e = $jcaughtN91994
            $error_ = 'Failed to create user table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN91994
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN92440 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92440, [Exception])) {
                $e = $jcaughtN92440
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN92440
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Backup Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([PaymentEntityFactory]::getInstance_0().getPaymentEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN92923 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92923, [Exception])) {
                $e = $jcaughtN92923
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN92923
            }
        }
        return $null
    }
    [object] update_0() {
        return $this.commonStrings.NOT_IMPLEMENTED
        return $null
    }
}


