# Generated Code Do Not Modify
# package admin.taghelpers

class BillingAddressHelper : Table {
    [object] $logUtil = $null
    [object] $stringUtil = $null
    [object] $weblisketSession = $null
    [object] $request = $null
    [object] $userName = $null
    [object] $streetAddress = $null
    [object] $portion = $null

    [void] initFields_BillingAddressHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
    }
    [object] jinit_BillingAddressHelper_2($hashMap, $pageContext) {
        $this.jinit_Table_0()
        $this.initFields_BillingAddressHelper()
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
            $success = [BillingAddressesEntity]::new().jinit_BillingAddressesEntity_1($this.stringUtil.EMPTY_STRING).drop_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN90571 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90571, [Exception])) {
                $e = $jcaughtN90571
            $error_ = 'Failed to drop Admin table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN90571
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [BillingAddressesEntity]::new().jinit_BillingAddressesEntity_1($this.stringUtil.EMPTY_STRING).createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN91022 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91022, [Exception])) {
                $e = $jcaughtN91022
            $error_ = 'Failed to create user table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN91022
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $billingAddressesEntity = [BillingAddressesEntity]::new().jinit_BillingAddressesEntity_1([StringUtil]::getInstance_0().EMPTY_STRING)
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2($billingAddressesEntity, $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN91443 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91443, [Exception])) {
                $e = $jcaughtN91443
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN91443
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Backup Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([BillingAddressesEntity]::new().jinit_BillingAddressesEntity_1([StringUtil]::getInstance_0().EMPTY_STRING))
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN91986 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91986, [Exception])) {
                $e = $jcaughtN91986
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN91986
            }
        }
        return $null
    }
    [object] insert_0() {
        try {
            $success = 'Successfully Added Billing Address'
            [BillingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).add_1($this.streetAddress)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'add()')
            }
            return $success
        } catch {
            $jcaughtN92476 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92476, [Exception])) {
                $e = $jcaughtN92476
            $error_ = 'Failed to add Billing Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'add()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN92476
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $success = 'Successfully Updated Billing Address'
            [BillingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).update_1($this.streetAddress)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Successfull update of a user Billing Address table', $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN92931 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92931, [Exception])) {
                $e = $jcaughtN92931
            $error_ = 'Failed update of a User Billing Address Table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN92931
            }
        }
        return $null
    }
    [object] setToShippingAddress_0() {
        try {
            $shippingAddressesEntityFactory = [ShippingAddressesEntityFactory]::getInstance_0()
            $streetAddress_l = $shippingAddressesEntityFactory.getInstance_1($this.weblisketSession.getUserName_0()).getDefault_0()
            if ((-not [JR]::isNull($streetAddress_l))) {
                $shippingAddressesEntityFactory.getInstance_1($this.weblisketSession.getUserName_0()).add_1($streetAddress_l)
            } else {
                return 'No Shipping Address'
            }
            return [StringUtil]::getInstance_0().EMPTY_STRING
        } catch {
            $jcaughtN93382 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN93382, [Exception])) {
                $e = $jcaughtN93382
            $error_ = 'Failed to Set Billing address to Shipping Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setToShippingAddress()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN93382
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $success = 'Successfully Removed Billing Address'
            [BillingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).remove_1($this.streetAddress.getId_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN93866 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN93866, [Exception])) {
                $e = $jcaughtN93866
            $error_ = 'Failed to remove Billing Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN93866
            }
        }
        return $null
    }
    [object] set_0() {
        try {
            $success = 'Successfully Set Billing Address'
            [BillingAddressesEntityFactory]::getInstance_0().getInstance_1($this.weblisketSession.getUserName_0()).setDefault_1($this.streetAddress.getId_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'set()')
            }
            return $success
        } catch {
            $jcaughtN94344 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN94344, [Exception])) {
                $e = $jcaughtN94344
            $error_ = 'Failed to set billing Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'set()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN94344
            }
        }
        return $null
    }
}


