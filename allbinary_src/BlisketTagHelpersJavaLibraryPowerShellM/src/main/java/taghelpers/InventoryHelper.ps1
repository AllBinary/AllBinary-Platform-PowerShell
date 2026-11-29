# Generated Code Do Not Modify
# package taghelpers

class InventoryHelper : TagHelper {
    [object] $logUtil = $null
    [object] $basicItemData = $null
    [object] $weblisketSession = $null
    [object] $response = $null
    [object] $request = $null
    [object] $streetAddress = $null
    [object] $id = $null
    [object] $searchRequest = $null

    [void] initFields_InventoryHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicItemData = [BasicItemData]::getInstance_0()
    }
    [object] jinit_InventoryHelper_2($propertiesHashMap, $pageContext) {
        $this.jinit_TagHelper_0()
        $this.initFields_InventoryHelper()
        $this.response = $pageContext.getResponse_0()
        $this.request = $pageContext.getRequest_0()
        $storeName = $propertiesHashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        $xslFile = $propertiesHashMap.get_1([TransformInfoData]::getInstance_0().TEMPLATEFILENAME)
        if ((-not [JR]::isNull($storeName))) {
            $storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
            $contentType = [AcceptableResponseGenerator]::getInstance_0().get_1($this.request)
            $searchParams = [SearchParams]::new().jinit_SearchParams_1($this.request)
            $this.searchRequest = [SearchRequest]::new().jinit_SearchRequest_6($storeFrontInterface, $searchParams, $xslFile, $contentType, $propertiesHashMap, $pageContext)
        }
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.id = $this.request.getParameter_1($this.basicItemData.ID)
    }
    [object] viewSummary_0() {
        try {
            $inventoryViewSearchInterface = [InventoryViewFactory]::getInstance_1($this.searchRequest)
            $result = $inventoryViewSearchInterface.getProduct_1($this.id)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Successfull Inventory View Summary', $this, 'viewSummary()')
            }
            return $result
        } catch {
            $jcaughtN73063 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73063, [Exception])) {
                $e = $jcaughtN73063
            $error_ = 'Failed to View Summary'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'viewSummary()', $e)
            }
            return (((($error_ + '<br>') + 'Exception: ') + [JR]::str($e)) + '<br>')
            } else {
                throw $jcaughtN73063
            }
        }
        return $null
    }
    [object] search_0() {
        try {
            $stringUtil = [StringUtil]::getInstance_0()
            $keywords = $this.searchRequest.getParams_0().get_0().get_1($this.basicItemData.KEYWORDS)
            if ((([JR]::isNull($keywords)) -or ($keywords.compareTo_1($stringUtil.EMPTY_STRING) -eq 0))) {
                return 'Please enter a keyword in the search field above the Search button.'
            }
            $inventoryViewSearchInterface = [InventoryViewFactory]::getInstance_1($this.searchRequest)
            $result = $inventoryViewSearchInterface.searchSingleDynamicPage_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3('Successful Inventory Dynamic Search', $this, 'searchSingleDynamicPage()')
            }
            return $result
        } catch {
            $jcaughtN73565 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73565, [Exception])) {
                $e = $jcaughtN73565
            $error_ = 'Failed to search Inventory by keyword'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'searchSingleDynamicPage()', $e)
            }
            return (((($error_ + '<br>') + 'Exception: ') + [JR]::str($e)) + '<br>')
            } else {
                throw $jcaughtN73565
            }
        }
        return $null
    }
}


