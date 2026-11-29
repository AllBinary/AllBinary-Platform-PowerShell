# Generated Code Do Not Modify
# package admin.tags

class OrderHistoryTag : TableTag {
    [object] $logUtil = $null
    [object] $status = $null

    [void] initFields_OrderHistoryTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderHistoryTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_OrderHistoryTag()
        $this.setTagHelperFactory_1([OrderHistoryHelperFactory]::new().jinit_OrderHistoryHelperFactory_0())
        $this.setTagRequestHelperFactory_1([OrderHistoryRequestHelperFactory]::new().jinit_OrderHistoryRequestHelperFactory_0())
        return $this
    }
    [void] setStatus_1($value) {
        $this.status = $value
    }
    [object] setOrderStatus_0() {
        try {
            $request = $this.pageContext.getRequest_0()
            $anyType = [OrderHistoryRequestHelperFactory]::new().jinit_OrderHistoryRequestHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            if (([JR]::isNull($this.status))) {
                $helperClass = [JR]::getClass($anyType)
                $method = $helperClass.getMethod_2('setOrderStatus', $null)
                $result = $method.invoke_2($anyType, $null)
                return $result
            } else {
                $helperClass = [JR]::getClass($anyType)
                $methodParams = [object[]]@(,([JR]::getClass($this.status)))
                $method = $helperClass.getMethod_2('setOrderStatus', $methodParams)
                $methodArgs = [object[]]@(,($this.status))
                $result = $method.invoke_2($anyType, $methodArgs)
                return $result
            }
        } catch {
            $jcaughtN70227 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70227, [LicensingException])) {
                $e = $jcaughtN70227
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70227, [Exception])) {
                $e = $jcaughtN70227
            $error_ = 'Failed to set Order Status'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setOrderStatus()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70227
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    $this.getPropertiesHashMap_0().put_2([OrderHistoryData]::STATUS, $this.status)
                    if (($this.getCommand_0().compareTo_1([OrderHistoryData]::SETSTATUS) -eq 0)) {
                        $this.setOrderStatus_0()
                    } else {
                        return ([TableTag]$this).doStartTag_0()
                    }
                }
            }
            return [JR]::getStatic([OrderHistoryTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71151 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71151, [LicensingException])) {
                $e = $jcaughtN71151
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderHistoryTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71151, [Exception])) {
                $e = $jcaughtN71151
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderHistoryTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71151
            }
        }
        return $null
    }
}


