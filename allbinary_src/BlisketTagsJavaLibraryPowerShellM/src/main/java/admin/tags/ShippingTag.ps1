# Generated Code Do Not Modify
# package admin.tags

class ShippingTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $command = $null
    [object] $storeName = $null
    [object] $propertiesHashMap = $null

    [void] initFields_ShippingTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ShippingTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_ShippingTag()
        return $this
    }
    [void] setCommand_1($command_l) {
        $this.command = $command_l
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [object] setShippingType_0() {
        try {
            $anyType = [ShippingHelperFactory]::new().jinit_ShippingHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('setShippingType', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN71204 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71204, [LicensingException])) {
                $e = $jcaughtN71204
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71204, [Exception])) {
                $e = $jcaughtN71204
            $error_ = 'Failed to view Shipping Type'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setShippingType()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71204
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.command))) {
                $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
                $this.propertiesHashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
                if (($this.command.compareTo_1([GLOBALS2]::SETSHIPPINGTYPE) -eq 0)) {
                    $this.setShippingType_0()
                }
            }
            return [JR]::getStatic([ShippingTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71741 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71741, [LicensingException])) {
                $e = $jcaughtN71741
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ShippingTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71741, [Exception])) {
                $e = $jcaughtN71741
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ShippingTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71741
            }
        }
        return $null
    }
}


