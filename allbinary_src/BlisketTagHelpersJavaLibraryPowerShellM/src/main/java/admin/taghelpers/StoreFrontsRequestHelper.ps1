# Generated Code Do Not Modify
# package admin.taghelpers

class StoreFrontsRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $pageContext = $null
    [object] $request = $null
    [object] $weblisketSession = $null
    [object] $storeName = $null
    [object] $modifyingStoreFrontInterface = $null
    [object] $portion = $null

    [void] initFields_StoreFrontsRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_StoreFrontsRequestHelper_2($hashMap, $pageContext_l) {
        $this.jinit_ModifyTable_0()
        $this.initFields_StoreFrontsRequestHelper()
        $this.pageContext = $pageContext_l
        $this.request = $pageContext_l.getRequest_0()
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext_l)
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.storeName = $this.weblisketSession.getStoreName_0()
        $this.modifyingStoreFrontInterface = [StoreFront]::new().jinit_StoreFront_1($this.request)
    }
    [object] update_0() {
        try {
            $success = 'Updated Successfully'
            $hashMapData = $this.modifyingStoreFrontInterface.toHashMap_0()
            [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0().update_1($hashMapData)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN73953 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73953, [Exception])) {
                $e = $jcaughtN73953
            $error_ = 'Failed to update storefronts table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73953
            }
        }
        return $null
    }
    [void] sendStoreCreatedEmails_0() {
        $storeManagerEmailSubject = ('Store Manager Nofification For Store: ' + $this.modifyingStoreFrontInterface.getName_0())
        $adminEmailSubject = ('Admin Notification For Store: ' + $this.modifyingStoreFrontInterface.getName_0())
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Store Created: ')
        $stringBuffer.append_1($this.modifyingStoreFrontInterface.getName_0())
        $stringBuffer.append_1("`n`n")
        $stringBuffer.append_1("Click here for the Admin Interface:`n")
        $stringBuffer.append_1($this.modifyingStoreFrontInterface.getCurrentHomeHostName_0())
        $stringBuffer.append_1("/admin/login.jsp`n`n")
        $stringBuffer.append_1("Goto Your Store:`n")
        $stringBuffer.append_1($this.modifyingStoreFrontInterface.getCurrentHomeHostName_0())
        $stringBuffer.append_1($this.modifyingStoreFrontInterface.getName_0())
        $stringBuffer.append_1('/index.jsp')
        $stringBuffer.append_1("`n`n")
        $stringBuffer.append_1('UserName: ')
        $stringBuffer.append_1($this.weblisketSession.getUserName_0())
        $adminEmailTextBody = $stringBuffer.toString_0()
        $adminBasicEmailInfo = [AdminEmailInfo]::new().jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody)
        $storeAdminBasicEmailInfo = [StoreEmailInfo]::new().jinit_StoreEmailInfo_3($this.modifyingStoreFrontInterface, $storeManagerEmailSubject, $adminEmailTextBody)
        $storeAdminEmailInfo = [EmailInfo]::new().jinit_EmailInfo_1($storeAdminBasicEmailInfo)
        $adminEmailInfo = [EmailInfo]::new().jinit_EmailInfo_1($adminBasicEmailInfo)
        $adminUserEmailEventHandler = [AdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_2($this.abeClientInformation, [UserEmailEventNameData]::STORECREATED)
        $storeAdminUserEmailEventHandler = [StoreAdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_3([UserEmailEventNameData]::STORECREATED, $this.abeClientInformation, $this.modifyingStoreFrontInterface)
        $storeAdminUserEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::STORECREATED, $storeAdminEmailInfo)
        $adminUserEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::STORECREATED, $adminEmailInfo)
    }
    [object] install_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Intall StoreFront Successfully: ')
            $stringBuffer.appendint_1($this.portion.getCurrent_0().intValue_0())
            $stringBuffer.append_1(' of ')
            $stringBuffer.appendint_1($this.portion.getTotal_0().intValue_0())
            $success = $stringBuffer.toString_0()
            $this.modifyingStoreFrontInterface.install_2($this.portion.getCurrent_0().intValue_0(), $this.portion.getTotal_0().intValue_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'install()')
            }
            return $success
        } catch {
            $jcaughtN75605 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75605, [Exception])) {
                $e = $jcaughtN75605
            $error_ = 'Failed to Install storefront'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'install()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75605
            }
        }
        return $null
    }
    [object] insert_0() {
        try {
            $success = 'Added Successfully'
            $values = $this.modifyingStoreFrontInterface.toVector_0()
            [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0().insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'insert()')
            }
            return $success
        } catch {
            $jcaughtN76277 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76277, [Exception])) {
                $e = $jcaughtN76277
            $error_ = 'Failed to add storefront'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insert()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN76277
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $success = 'Delete Successfully'
            [StoreFrontsEntityFactory]::getInstance_0().getStoreFrontsEntityInstance_0().delete_1($this.storeName)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN76757 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76757, [Exception])) {
                $e = $jcaughtN76757
            $error_ = 'Failed to delete storefronts table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN76757
            }
        }
        return $null
    }
}


