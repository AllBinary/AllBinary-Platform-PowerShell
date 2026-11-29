# Generated Code Do Not Modify
# package admin.taghelpers

class PaymentGatewayHelper : BasicTable {
    [object] $logUtil = $null
    [object] $weblisketSession = $null
    [object] $httpServletRequest = $null
    [object] $portion = $null

    [void] initFields_PaymentGatewayHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentGatewayHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_PaymentGatewayHelper()
        try {
            $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext)
            $this.httpServletRequest = $pageContext.getRequest_0()
            $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        } catch {
            $jcaughtN71301 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71301, [Exception])) {
                $e = $jcaughtN71301
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENTERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71301
            }
        }
        return $this
    }
    [object] insert_0() {
        try {
            $paymentGatewayInterface = [PaymentGatewayInterfaceFactory]::new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($this.httpServletRequest)
            $paymentGatewayInterface.setStoreName_1($this.weblisketSession.getStoreName_0())
            [PaymentGatewayEntityFactory]::getInstance_0().add_1($paymentGatewayInterface)
            $success = 'Successfully Added New Payment Gateway'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return ($success + '<br/>')
        } catch {
            $jcaughtN71704 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71704, [Exception])) {
                $e = $jcaughtN71704
            $error_ = 'Failed to add'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'add()', $e)
            }
            return (((($error_ + '<br>') + 'Exception: ') + [JR]::str($e)) + '<br>')
            } else {
                throw $jcaughtN71704
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $paymentGatewayInterface = [PaymentGatewayInterfaceFactory]::new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($this.httpServletRequest)
            $paymentGatewayInterface.setStoreName_1($this.weblisketSession.getStoreName_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Gateway Name: ')
                $stringBuffer.append_1($paymentGatewayInterface.getName_0())
                $stringBuffer.append_1(' HashMap=')
                $stringBuffer.append_1($paymentGatewayInterface.toHashMap_1($true).toString_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'update()')
            }
            [PaymentGatewayEntityFactory]::getInstance_0().update_1($paymentGatewayInterface)
            $success = 'Successfully Updated Payment Gateway information'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return ($success + '<br/>')
        } catch {
            $jcaughtN72278 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72278, [Exception])) {
                $e = $jcaughtN72278
            $error_ = 'Failed to update payment gateway information'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return (((($error_ + '<br/>') + 'Exception: ') + [JR]::str($e)) + '<br/>')
            } else {
                throw $jcaughtN72278
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $paymentGatewayInterface = [PaymentGatewayInterfaceFactory]::new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($this.httpServletRequest)
            $paymentGatewayInterface.setStoreName_1($this.weblisketSession.getStoreName_0())
            $storeName = $paymentGatewayInterface.getStoreName_0()
            $gatewayName = $paymentGatewayInterface.getName_0()
            [PaymentGatewayEntityFactory]::getInstance_0().remove_2($storeName, [BasicPaymentTypeUtil]::getInstance_0().get_1($gatewayName))
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Successfully Removed payment gateway where store name=')
            $stringBuffer.append_1($storeName)
            $stringBuffer.append_1(' and gateway name=')
            $stringBuffer.append_1($gatewayName)
            $success = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return ($success + '<br/>')
        } catch {
            $jcaughtN73149 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73149, [Exception])) {
                $e = $jcaughtN73149
            $error_ = 'Failed to remove payment gateway from table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'remove()', $e)
            }
            return (((($error_ + '<br/>') + 'Exception: ') + [JR]::str($e)) + '<br>')
            } else {
                throw $jcaughtN73149
            }
        }
        return $null
    }
    [object] drop_0() {
        try {
            $success = [PaymentGatewayEntityFactory]::getInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN74011 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74011, [Exception])) {
                $e = $jcaughtN74011
            $error_ = 'Failed to drop payment transaction result table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN74011
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [PaymentGatewayEntityFactory]::getInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN74444 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74444, [Exception])) {
                $e = $jcaughtN74444
            $error_ = 'Failed to create payment transaction result table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74444
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([PaymentGatewayEntityFactory]::getInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN74847 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74847, [Exception])) {
                $e = $jcaughtN74847
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74847
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([PaymentGatewayEntityFactory]::getInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN75325 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75325, [Exception])) {
                $e = $jcaughtN75325
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75325
            }
        }
        return $null
    }
}


