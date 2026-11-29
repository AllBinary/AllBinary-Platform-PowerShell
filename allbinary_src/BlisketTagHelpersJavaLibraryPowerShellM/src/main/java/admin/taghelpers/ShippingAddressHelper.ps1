# Generated Code Do Not Modify
# package admin.taghelpers

class ShippingAddressHelper : BasicTable {
    [object] $logUtil = $null
    [object] $stringUtil = $null
    [object] $weblisketSession = $null
    [object] $request = $null
    [object] $userName = $null
    [object] $streetAddress = $null
    [object] $portion = $null

    [void] initFields_ShippingAddressHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
    }
    [object] jinit_ShippingAddressHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_ShippingAddressHelper()
        $this.request = $pageContext.getRequest_0()
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext)
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        $this.getAddressForm_0()
        return $this
    }
    [void] getAddressForm_0() {
        $this.userName = $this.request.getParameter_1([UserData]::USERNAME)
        if (([JR]::isNull($this.userName))) {
            $this.userName = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLEUSERNAME)
        }
        $this.streetAddress = [StreetAddress]::new().jinit_StreetAddress_1($this.request)
    }
    [object] drop_0() {
        try {
            $success = [ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1($this.stringUtil.EMPTY_STRING).drop_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN73899 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73899, [Exception])) {
                $e = $jcaughtN73899
            $error_ = 'Failed to drop Admin table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN73899
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1($this.stringUtil.EMPTY_STRING).createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN74350 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74350, [Exception])) {
                $e = $jcaughtN74350
            $error_ = 'Failed to create user table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74350
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1([StringUtil]::getInstance_0().EMPTY_STRING), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN74771 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74771, [Exception])) {
                $e = $jcaughtN74771
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74771
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Backup Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([ShippingAddressesEntity]::new().jinit_ShippingAddressesEntity_1([StringUtil]::getInstance_0().EMPTY_STRING))
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN75269 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75269, [Exception])) {
                $e = $jcaughtN75269
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75269
            }
        }
        return $null
    }
    [object] insert_0() {
        try {
            $success = 'Successfully Added Shipping Address'
            [ShippingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).add_1($this.streetAddress)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert')
            }
            return $success
        } catch {
            $jcaughtN75759 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75759, [Exception])) {
                $e = $jcaughtN75759
            $error_ = 'Failed to add Shipping streetAddress'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insert', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75759
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Successfully Updated Shipping Address'
            [ShippingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).update_1($this.streetAddress)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Successfull update of a Users Shipping Address table', $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN76214 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76214, [Exception])) {
                $e = $jcaughtN76214
            $error_ = 'Failed update of a Users Shipping Address Table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update', $e)
            }
            return $error_
            } else {
                throw $jcaughtN76214
            }
        }
        return $null
    }
    [object] setToBillingAddress_0() {
        try {
            $streetAddress_l = [BillingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).getDefault_0()
            if ((-not [JR]::isNull($streetAddress_l))) {
                [ShippingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).add_1($streetAddress_l)
            } else {
                return 'No Billing Address'
            }
            return [StringUtil]::getInstance_0().EMPTY_STRING
        } catch {
            $jcaughtN76665 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76665, [Exception])) {
                $e = $jcaughtN76665
            $error_ = 'Failed Setting Shipping address to Billing Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setToBillingAddress()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN76665
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $success = 'Successfully Removed Shipping Address'
            [ShippingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).remove_1($this.streetAddress.getId_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'remove()')
            }
            return $success
        } catch {
            $jcaughtN77122 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77122, [Exception])) {
                $e = $jcaughtN77122
            $error_ = 'Failed to remove Shipping Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'remove()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN77122
            }
        }
        return $null
    }
    [object] set_0() {
        try {
            $success = 'Successfully Set Shipping Address'
            [ShippingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).setDefault_1($this.streetAddress.getId_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'set()')
            }
            return $success
        } catch {
            $jcaughtN77600 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77600, [Exception])) {
                $e = $jcaughtN77600
            $error_ = 'Failed to set Shipping Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'set()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN77600
            }
        }
        return $null
    }
}


