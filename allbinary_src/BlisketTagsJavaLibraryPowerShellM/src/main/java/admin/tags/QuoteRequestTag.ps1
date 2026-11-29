# Generated Code Do Not Modify
# package admin.tags

class QuoteRequestTag : TableTag {
    [object] $logUtil = $null
    [object] $storeName = $null

    [void] initFields_QuoteRequestTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_QuoteRequestTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_QuoteRequestTag()
        $this.setTagHelperFactory_1([QuoteHelperFactory]::new().jinit_QuoteHelperFactory_0())
        $this.setTagRequestHelperFactory_1([QuoteRequestHelperFactory]::new().jinit_QuoteRequestHelperFactory_0())
        return $this
    }
    [void] setStoreName_1($storeName_l) {
        $this.storeName = $storeName_l
    }
    [object] email_0() {
        try {
            $anyType = [QuoteHelperFactory]::new().jinit_QuoteHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2('email', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70173 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70173, [LicensingException])) {
                $e = $jcaughtN70173
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70173, [Exception])) {
                $e = $jcaughtN70173
            $error_ = 'Failed to send QuoteRequest emails'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'sendEmail()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70173
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                $this.getPropertiesHashMap_0().put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
                if (($this.getCommand_0().compareTo_1('EMAIL') -eq 0)) {
                    $this.email_0()
                    return $this.EVAL_BODY_INCLUDE
                } else {
                    return ([TableTag]$this).doStartTag_0()
                }
            }
            return [JR]::getStatic([QuoteRequestTag], 'SKIP_BODY')
        } catch {
            $jcaughtN70707 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70707, [LicensingException])) {
                $e = $jcaughtN70707
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([QuoteRequestTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN70707, [Exception])) {
                $e = $jcaughtN70707
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([QuoteRequestTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN70707
            }
        }
        return $null
    }
}


