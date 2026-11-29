# Generated Code Do Not Modify
# package admin.taghelpers

class QuoteRequestHelper : ModifyTable {
    [object] $logUtil = $null
    [object] $weblisketSession = $null
    [object] $storeFrontInterface = $null
    [object] $quoteRequest = $null

    [void] initFields_QuoteRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_QuoteRequestHelper_2($hashMap, $pageContext) {
        $this.jinit_ModifyTable_0()
        $this.initFields_QuoteRequestHelper()
        $request = $pageContext.getRequest_0()
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext)
        $this.quoteRequest = [QuoteRequest]::new().jinit_QuoteRequest_2($this.weblisketSession.getUserName_0(), $request)
        $storeName = $hashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        if ((-not [JR]::isNull($storeName))) {
            $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        }
        return $this
    }
    [object] isValid_0() {
        return $this.quoteRequest.isValid_0()
        return $null
    }
    [object] validationInfo_0() {
        return $this.quoteRequest.validationInfo_0()
        return $null
    }
    [object] insert_0() {
        try {
            $values = $this.quoteRequest.toVector_0()
            [QuoteRequestEntityFactory]::getInstance_0().getQuoteRequestEntityInstance_0().insert_1($values)
            $success = 'New QuoteRequest Successfully added to the QuoteRequest Table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'add()')
            }
            return $success
        } catch {
            $jcaughtN72184 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72184, [Exception])) {
                $e = $jcaughtN72184
            $error_ = 'Failed to add QuoteRequest'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'add()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72184
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $values = $this.quoteRequest.toHashMap_0()
            [QuoteRequestEntityFactory]::getInstance_0().getQuoteRequestEntityInstance_0().update_2($this.quoteRequest.getUserName_0(), $values)
            $success = 'New QuoteRequest Successfully updated'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN72660 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72660, [Exception])) {
                $e = $jcaughtN72660
            $error_ = 'Failed to update QuoteRequest'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72660
            }
        }
        return $null
    }
    [object] delete_0() {
        return $this.commonStrings.NOT_IMPLEMENTED
        return $null
    }
}


