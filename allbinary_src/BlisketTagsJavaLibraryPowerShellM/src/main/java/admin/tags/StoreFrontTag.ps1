# Generated Code Do Not Modify
# package admin.tags

class StoreFrontTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $command = $null
    [object] $storeName = $null
    [object] $propertiesHashMap = $null

    [void] initFields_StoreFrontTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_StoreFrontTag()
        return $this
    }
    [void] setCommand_1($command_l) {
        $this.command = $command_l
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [object] getCurrentLocation_0() {
        try {
            $anyType = [StoreFrontHelperFactory]::new().jinit_StoreFrontHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('getCurrentLocation', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70912 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70912, [LicensingException])) {
                $e = $jcaughtN70912
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70912, [Exception])) {
                $e = $jcaughtN70912
            $error_ = 'Failed to retrieve current location'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getCurrentLocation()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70912
            }
        }
        return $null
    }
    [object] getCurrentHomeLocation_0() {
        try {
            $anyType = [StoreFrontHelperFactory]::new().jinit_StoreFrontHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('getCurrentHomeLocation', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN71414 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71414, [LicensingException])) {
                $e = $jcaughtN71414
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71414, [Exception])) {
                $e = $jcaughtN71414
            $error_ = 'Failed to retrieve current home location'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getCurrentHomeLocation()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN71414
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.command))) {
                $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
                $this.propertiesHashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
                if (($this.command.compareTo_1([GLOBALS2]::GETCURRENTLOCATION) -eq 0)) {
                    $this.pageContext.getOut_0().print_1($this.getCurrentLocation_0())
                } elseif (($this.command.compareTo_1([GLOBALS2]::GETCURRENTHOMELOCATION) -eq 0)) {
                    $this.pageContext.getOut_0().print_1($this.getCurrentHomeLocation_0())
                }
            }
            return [JR]::getStatic([StoreFrontTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71916 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71916, [LicensingException])) {
                $e = $jcaughtN71916
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreFrontTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71916, [Exception])) {
                $e = $jcaughtN71916
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreFrontTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71916
            }
        }
        return $null
    }
}


