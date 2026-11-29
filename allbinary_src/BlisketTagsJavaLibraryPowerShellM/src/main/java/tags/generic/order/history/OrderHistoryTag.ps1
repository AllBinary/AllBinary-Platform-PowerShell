# Generated Code Do Not Modify
# package tags.generic.order.history

class OrderHistoryTag : StoreValidationTransformTag {
    [object] $logUtil = $null
    [object] $status = $null

    [void] initFields_OrderHistoryTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_OrderHistoryTag()
        return $this
    }
    [void] setStatus_1($value) {
        $this.status = $value
    }
    [object] setOrderStatus_0() {
        try {
            $anyType = [OrderHistoryHelperFactory]::new().jinit_OrderHistoryHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2('setOrderStatus', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70844 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70844, [LicensingException])) {
                $e = $jcaughtN70844
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70844, [Exception])) {
                $e = $jcaughtN70844
            $error_ = 'Failed to view order table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setOrderStatus()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70844
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Basic Order History View')
            $this.setObjectFile_1('views.generic.order.history.ValidationView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([OrderHistoryData]::SETSTATUS) -eq 0)) {
                    $this.getPropertiesHashMap_0().put_2([OrderHistoryData]::STATUS, $this.status)
                    $this.pageContext.getOut_0().print_1($this.setOrderStatus_0())
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN71382 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71382, [LicensingException])) {
                $e = $jcaughtN71382
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderHistoryTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71382, [Exception])) {
                $e = $jcaughtN71382
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderHistoryTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71382
            }
        }
        return $null
    }
}


