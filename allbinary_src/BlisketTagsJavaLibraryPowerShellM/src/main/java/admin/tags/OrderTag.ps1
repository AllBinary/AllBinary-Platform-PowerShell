# Generated Code Do Not Modify
# package admin.tags

class OrderTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $command = $null
    [object] $storeName = $null
    [object] $propertiesHashMap = $null

    [void] initFields_OrderTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_OrderTag()
        return $this
    }
    [void] setCommand_1($command_l) {
        $this.command = $command_l
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [object] process_0() {
        try {
            $anyType = [OrderHelperFactory]::new().jinit_OrderHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2($this.commonStrings.PROCESS, $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN71517 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71517, [LicensingException])) {
                $e = $jcaughtN71517
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71517, [Exception])) {
                $e = $jcaughtN71517
            $error_ = 'Failed to Process Order: '
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            }
            return $error_
            } else {
                throw $jcaughtN71517
            }
        }
        return $null
    }
    [object] setPaymentGateway_0() {
        try {
            $anyType = [OrderHelperFactory]::new().jinit_OrderHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('setPaymentGateway', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN72081 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72081, [LicensingException])) {
                $e = $jcaughtN72081
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN72081, [Exception])) {
                $e = $jcaughtN72081
            $error_ = 'Failed to setPaymentGateway for Order'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setPaymentGateway()', $e)
            }
            return $false
            } else {
                throw $jcaughtN72081
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.command))) {
                $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
                $this.propertiesHashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
                if (($this.command.compareTo_1([GLOBALS2]::PROCESS) -eq 0)) {
                    $this.process_0()
                } elseif (($this.command.compareTo_1([PaymentGatewayData]::NAME.toString_0()) -eq 0)) {
                    if (([JR]::eq($this.setPaymentGateway_0(), $true))) {
                        return [TagSupport]::EVAL_BODY_INCLUDE
                    }
                }
            }
            return [TagSupport]::SKIP_BODY
        } catch {
            $jcaughtN72626 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72626, [LicensingException])) {
                $e = $jcaughtN72626
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN72626, [Exception])) {
                $e = $jcaughtN72626
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN72626
            }
        }
        return $null
    }
}


