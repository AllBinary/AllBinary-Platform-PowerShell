# Generated Code Do Not Modify
# package admin.taghelpers

class QuoteHelper : BasicTable {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $weblisketSession = $null
    [object] $storeFrontInterface = $null
    [object] $portion = $null

    [void] initFields_QuoteHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_QuoteHelper_2($hashMap, $pageContext) {
        $this.jinit_BasicTable_0()
        $this.initFields_QuoteHelper()
        $storeName = $hashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        if ((-not [JR]::isNull($storeName))) {
            $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        } else {
            $this.storeFrontInterface = [StoreFront]::new().jinit_StoreFront_0()
        }
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext)
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap)
        return $this
    }
    [void] emailUser_1($quoteRequest) {
        $user = [UserEntityFactory]::getInstance_0().getUser_1($quoteRequest.getUserName_0())
        $userEmailSubject = 'Quote Request Receipt'
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('This is just a verification email. ')
        $stringBuffer.append_1('We usually respond to quote request within 24 hours.')
        $stringBuffer.append_1("`n`nThank You For Your Business.")
        $userEmailTextBody = $stringBuffer.toString_0()
        $basicEmailInfo = [StoreEmailInfo]::new().jinit_StoreEmailInfo_3($this.storeFrontInterface, $userEmailSubject, $userEmailTextBody)
        $emailInfo = [EmailInfo]::new().jinit_EmailInfo_1($basicEmailInfo)
        $userEmailEventHandler = [UserEmailEventHandlerSingletons]::getInstance_0().getInstance_3($this.abeClientInformation, [UserEmailEventNameData]::QUOTEREQUEST, $user)
        $userEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::QUOTEREQUEST, $emailInfo)
    }
    [void] emailAdmins_1($quoteRequest) {
        $adminEmailSubject = 'Quote Request'
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("`nUserName: ")
        $stringBuffer.append_1($quoteRequest.getUserName_0())
        $stringBuffer.append_1("`nProject Info: `n")
        $stringBuffer.append_1($quoteRequest.getProjectInfo_0())
        $stringBuffer.append_1("`nUser Comments: `n")
        $stringBuffer.append_1($quoteRequest.getUserComments_0())
        $stringBuffer.append_1("`nBudget: `n")
        $stringBuffer.append_1($quoteRequest.getBudget_0())
        $stringBuffer.append_1("`nTime Frame: `n")
        $stringBuffer.append_1($quoteRequest.getTimeFrame_0())
        $stringBuffer.append_1("`nComments: `n")
        $stringBuffer.append_1($quoteRequest.getComments_0())
        $adminEmailTextBody = $stringBuffer.toString_0()
        $basicEmailInfo = [StoreEmailInfo]::new().jinit_StoreEmailInfo_3($this.storeFrontInterface, $adminEmailSubject, $adminEmailTextBody)
        $emailInfo = [EmailInfo]::new().jinit_EmailInfo_1($basicEmailInfo)
        $storeAdminUserEmailEventHandler = [AdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_2($this.abeClientInformation, [UserEmailEventNameData]::QUOTEREQUEST)
        $adminUserEmailEventHandler = [StoreAdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_3([UserEmailEventNameData]::QUOTEREQUEST, $this.abeClientInformation, $this.storeFrontInterface)
        $storeAdminUserEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::QUOTEREQUEST, $emailInfo)
        $adminUserEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::QUOTEREQUEST, $emailInfo)
    }
    [object] email_0() {
        try {
            $quoteRequestEntity = [QuoteRequestEntityFactory]::getInstance_0().getQuoteRequestEntityInstance_0()
            $userName = $this.weblisketSession.getUserName_0()
            $vector = $quoteRequestEntity.getIds_1($userName)
            $id = 0
            $size = $vector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $nextId = ($vector.get_1($index)).intValue_0()
                if (($id -lt $nextId)) {
                    $id = $nextId
                }
            }
            $quoteRequest = $quoteRequestEntity.get_2($userName, $id)
            if ((-not [JR]::isNull($quoteRequest))) {
                $this.emailUser_1($quoteRequest)
                $this.emailAdmins_1($quoteRequest)
                return 'Thank You For Your Business.<p/>'
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Quote Request'))
            }
        } catch {
            $jcaughtN79240 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79240, [Exception])) {
                $e = $jcaughtN79240
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'email', $e)
            }
            return 'Thank You For Your Business.<p>'
            } else {
                throw $jcaughtN79240
            }
        }
        return $null
    }
    [object] drop_0() {
        try {
            $success = [QuoteRequestEntityFactory]::getInstance_0().getQuoteRequestEntityInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN80086 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80086, [Exception])) {
                $e = $jcaughtN80086
            $error_ = 'Failed to drop QuoteRequest table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN80086
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [QuoteRequestEntityFactory]::getInstance_0().getQuoteRequestEntityInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN80527 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80527, [Exception])) {
                $e = $jcaughtN80527
            $error_ = 'Failed to create new QuoteRequest table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN80527
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([QuoteRequestEntityFactory]::getInstance_0().getQuoteRequestEntityInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN80938 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80938, [Exception])) {
                $e = $jcaughtN80938
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN80938
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([QuoteRequestEntityFactory]::getInstance_0().getQuoteRequestEntityInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN81421 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81421, [Exception])) {
                $e = $jcaughtN81421
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN81421
            }
        }
        return $null
    }
}


