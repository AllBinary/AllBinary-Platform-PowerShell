# Generated Code Do Not Modify
# package admin.tags

class BillingAddressTag : TableTag {
    [object] $logUtil = $null
    [object] $value = $null

    [void] initFields_BillingAddressTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BillingAddressTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_BillingAddressTag()
        $this.setTagHelperFactory_1([BillingAddressHelperFactory]::new().jinit_BillingAddressHelperFactory_0())
        $this.setTagRequestHelperFactory_1([BillingAddressHelperFactory]::new().jinit_BillingAddressHelperFactory_0())
        return $this
    }
    [void] setValue_1($value_l) {
        $this.value = $value_l
    }
    [object] set_0() {
        try {
            $anyType = [BillingAddressHelperFactory]::new().jinit_BillingAddressHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('set', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70029 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70029, [LicensingException])) {
                $e = $jcaughtN70029
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70029, [Exception])) {
                $e = $jcaughtN70029
            $error_ = 'Failed to set billing Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'set()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70029
            }
        }
        return $null
    }
    [object] setToShippingAddress_0() {
        try {
            $anyType = [BillingAddressHelperFactory]::new().jinit_BillingAddressHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('setToShippingAddress', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70566 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70566, [LicensingException])) {
                $e = $jcaughtN70566
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70566, [Exception])) {
                $e = $jcaughtN70566
            $error_ = 'Failed to Set Billing address to Shipping Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setToShippingAddress()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70566
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    if (($this.getCommand_0().compareTo_1([BillingAddressData]::SELECT) -eq 0)) {
                        $this.set_0()
                        return $this.EVAL_BODY_INCLUDE
                    } elseif (($this.getCommand_0().compareTo_1([BillingAddressData]::SETTOSHIPPINGADDRESS) -eq 0)) {
                        $this.setToShippingAddress_0()
                    } else {
                        return ([TableTag]$this).doStartTag_0()
                    }
                }
            }
            return [JR]::getStatic([BillingAddressTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71103 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71103, [LicensingException])) {
                $e = $jcaughtN71103
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BillingAddressTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71103, [Exception])) {
                $e = $jcaughtN71103
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BillingAddressTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71103
            }
        }
        return $null
    }
}


