# Generated Code Do Not Modify
# package admin.tags

class OrderItemsTag : TableTag {
    [object] $logUtil = $null
    [object] $status = $null

    [void] initFields_OrderItemsTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OrderItemsTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_OrderItemsTag()
        $this.setTagHelperFactory_1([OrderItemsHelperFactory]::new().jinit_OrderItemsHelperFactory_0())
        $this.setTagRequestHelperFactory_1([OrderItemsRequestHelperFactory]::new().jinit_OrderItemsRequestHelperFactory_0())
        return $this
    }
    [void] setStatus_1($value) {
        $this.status = $value
    }
    [object] setOrderStatus_0() {
        try {
            $anyType = [OrderItemsRequestHelperFactory]::new().jinit_OrderItemsRequestHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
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
            $jcaughtN70202 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70202, [LicensingException])) {
                $e = $jcaughtN70202
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70202, [Exception])) {
                $e = $jcaughtN70202
            $error_ = ('Failed to set Order status to: ' + $this.status)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setOrderStatus()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70202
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
                        $this.pageContext.getOut_0().print_1($this.setOrderStatus_0())
                    } else {
                        return ([TableTag]$this).doStartTag_0()
                    }
                }
            }
            return [JR]::getStatic([OrderItemsTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71087 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71087, [LicensingException])) {
                $e = $jcaughtN71087
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderItemsTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71087, [Exception])) {
                $e = $jcaughtN71087
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([OrderItemsTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71087
            }
        }
        return $null
    }
}


