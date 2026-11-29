# Generated Code Do Not Modify
# package admin.tags

class ShippingAddressTag : TableTag {
    [object] $logUtil = $null
    [object] $value = $null

    [void] initFields_ShippingAddressTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ShippingAddressTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_ShippingAddressTag()
        $this.setTagHelperFactory_1([ShippingAddressHelperFactory]::new().jinit_ShippingAddressHelperFactory_0())
        $this.setTagRequestHelperFactory_1([ShippingAddressHelperFactory]::new().jinit_ShippingAddressHelperFactory_0())
        return $this
    }
    [void] setValue_1($value_l) {
        $this.value = $value_l
    }
    [object] set_0() {
        try {
            $anyType = [ShippingAddressHelperFactory]::new().jinit_ShippingAddressHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('set', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70019 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70019, [LicensingException])) {
                $e = $jcaughtN70019
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70019, [Exception])) {
                $e = $jcaughtN70019
            $error_ = 'Failed to set Shipping Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'set()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70019
            }
        }
        return $null
    }
    [object] setToBillingAddress_0() {
        try {
            $anyType = [ShippingAddressHelperFactory]::new().jinit_ShippingAddressHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('setToBillingAddress', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70556 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70556, [LicensingException])) {
                $e = $jcaughtN70556
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70556, [Exception])) {
                $e = $jcaughtN70556
            $error_ = 'Failed Setting Shipping address to Billing Address'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setShippingAddressToBillingAddress()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70556
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    if (($this.getCommand_0().compareTo_1([ShippingAddressData]::SELECT) -eq 0)) {
                        $this.set_0()
                        return $this.EVAL_BODY_INCLUDE
                    } elseif (($this.getCommand_0().compareTo_1([ShippingAddressData]::SETTOBILLINGADDRESS) -eq 0)) {
                        $this.setToBillingAddress_0()
                    } else {
                        return ([TableTag]$this).doStartTag_0()
                    }
                }
            }
            return [JR]::getStatic([ShippingAddressTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71093 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71093, [LicensingException])) {
                $e = $jcaughtN71093
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ShippingAddressTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71093, [Exception])) {
                $e = $jcaughtN71093
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ShippingAddressTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71093
            }
        }
        return $null
    }
}


