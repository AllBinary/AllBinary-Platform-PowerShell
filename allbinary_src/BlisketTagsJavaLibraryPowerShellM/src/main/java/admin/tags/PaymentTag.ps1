# Generated Code Do Not Modify
# package admin.tags

class PaymentTag : TableTag {
    [object] $logUtil = $null
    [object] $storeName = $null
    [object] $propertiesHashMap = $null

    [void] initFields_PaymentTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_PaymentTag()
        $this.setTagHelperFactory_1([PaymentHelperFactory]::new().jinit_PaymentHelperFactory_0())
        $this.setTagRequestHelperFactory_1([PaymentHelperFactory]::new().jinit_PaymentHelperFactory_0())
        return $this
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [object] select_0() {
        try {
            $anyType = [PaymentHelperFactory]::new().jinit_PaymentHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('select', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN71298 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71298, [LicensingException])) {
                $e = $jcaughtN71298
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71298, [Exception])) {
                $e = $jcaughtN71298
            $error_ = 'Failed to select Payment'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'selectPayment()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71298
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
                $this.propertiesHashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    if (($this.getCommand_0().compareTo_1([PaymentData]::SELECT) -eq 0)) {
                        $output = $this.select_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1(($output + '<br />'))
                        }
                        return $this.EVAL_BODY_INCLUDE
                    } else {
                        return ([TableTag]$this).doStartTag_0()
                    }
                }
            }
            return [JR]::getStatic([PaymentTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71832 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71832, [LicensingException])) {
                $e = $jcaughtN71832
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([PaymentTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71832, [Exception])) {
                $e = $jcaughtN71832
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([PaymentTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71832
            }
        }
        return $null
    }
}


