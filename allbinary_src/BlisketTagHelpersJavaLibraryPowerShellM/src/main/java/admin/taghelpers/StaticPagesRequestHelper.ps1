# Generated Code Do Not Modify
# package admin.taghelpers

class StaticPagesRequestHelper : AbContext {
    static [string] $jinterfaces = ' TagHelperInterface '
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $request = $null
    [object] $storeName = $null
    [object] $searchParams = $null
    [object] $xslFile = $null

    [void] initFields_StaticPagesRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_StaticPagesRequestHelper_2($propertiesHashMap_l, $pageContext_l) {
        $this.jinit_AbContext_2($propertiesHashMap_l, $pageContext_l)
        $this.initFields_StaticPagesRequestHelper()
        $this.request = $pageContext_l.getRequest_0()
        $this.xslFile = $propertiesHashMap_l.get_1([TransformInfoData]::getInstance_0().TEMPLATEFILENAME)
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.storeName = $this.request.getParameter_1([StoreFrontData]::getInstance_0().NAME)
        $this.searchParams = [SearchParams]::new().jinit_SearchParams_1($this.request)
    }
    [void] email_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
                $this.logUtil.putF_3('Generated Static Pages Notification Email', $this, 'email')
            }
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.storeName)
            $adminEmailSubject = 'Generated Static Pages Email Notification'
            $adminEmailTextBody = ('Generated static pages for store: ' + $this.storeName)
            $adminBasicEmailInfo = [AdminEmailInfo]::new().jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody)
            $storeAdminBasicEmailInfo = [StoreEmailInfo]::new().jinit_StoreEmailInfo_3($storeFrontInterface, $adminEmailSubject, $adminEmailTextBody)
            $storeAdminEmailInfo = [EmailInfo]::new().jinit_EmailInfo_1($storeAdminBasicEmailInfo)
            $adminEmailInfo = [EmailInfo]::new().jinit_EmailInfo_1($adminBasicEmailInfo)
            $adminUserEmailEventHandler = [AdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_2($this.abeClientInformation, [UserEmailEventNameData]::STOREGENERATINGSTATICPAGES)
            $storeAdminUserEmailEventHandler = [StoreAdminUserEmailEventHandlerSingletons]::getInstance_0().getInstance_3([UserEmailEventNameData]::STOREGENERATINGSTATICPAGES, $this.abeClientInformation, $storeFrontInterface)
            $storeAdminUserEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::STOREGENERATINGSTATICPAGES, $storeAdminEmailInfo)
            $adminUserEmailEventHandler.receiveEmailInfo_2([UserEmailEventNameData]::STOREGENERATINGSTATICPAGES, $adminEmailInfo)
        } catch {
            $jcaughtN74093 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74093, [Exception])) {
                $e = $jcaughtN74093
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'email', $e)
            }
            } else {
                throw $jcaughtN74093
            }
        }
    }
    [object] generateStaticPages_0() {
        try {
            $contentType = [AcceptableResponseGenerator]::getInstance_0().get_1($this.request)
            $searchRequest = [SearchRequest]::new().jinit_SearchRequest_6($null, $this.searchParams, $this.xslFile, $contentType, $this.getPropertiesHashMap_0(), $this.getPageContext_0())
            $success = [ProductListingFactory]::getInstance_1($searchRequest).generateAll_1($this.storeName)
            $this.email_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'generateStaticPages()')
            }
            return $success
        } catch {
            $jcaughtN75043 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75043, [Exception])) {
                $e = $jcaughtN75043
            $error_ = 'Failed to generate staticpages table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateStaticPages()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75043
            }
        }
        return $null
    }
    [object] makePublic_0() {
        try {
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.storeName)
            $fromAbPath = [AbPath]::new().jinit_AbPath_2(($storeFrontInterface.getTestHtmlPath_0() + $storeFrontInterface.getStaticPath_0()), [StringUtil]::getInstance_0().EMPTY_STRING)
            $toAbPath = [AbPath]::new().jinit_AbPath_2(((([URLGLOBALS]::getWebappPath_0() + $storeFrontInterface.getName_0()) + [AbPathData]::getInstance_0().SEPARATOR) + $storeFrontInterface.getStaticPath_0()), [StringUtil]::getInstance_0().EMPTY_STRING)
            [FileUtil]::getInstance_0().copy_2($fromAbPath, $toAbPath)
            $success = 'Made Public'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'makePublic()')
            }
            return $success
        } catch {
            $jcaughtN75652 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75652, [Exception])) {
                $e = $jcaughtN75652
            $error_ = 'Failed to makePublic'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'makePublic()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75652
            }
        }
        return $null
    }
}


