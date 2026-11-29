# Generated Code Do Not Modify
# package admin.tags

class BasketTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $command = $null
    [object] $storeName = $null
    [object] $propertiesHashMap = $null

    [void] initFields_BasketTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasketTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_BasketTag()
        return $this
    }
    [void] setCommand_1($command_l) {
        $this.command = $command_l
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
    }
    [object] isBasketEmpty_0() {
        try {
            $anyType = [BasketHelperFactory]::new().jinit_BasketHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('isBasketEmpty', $null)
            $emptyBoolean = $method.invoke_2($anyType, $null)
            return $emptyBoolean.booleanValue_0()
        } catch {
            $jcaughtN70774 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70774, [LicensingException])) {
                $e = $jcaughtN70774
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70774, [Exception])) {
                $e = $jcaughtN70774
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isBasketEmpty()', $e)
            }
            return $true
            } else {
                throw $jcaughtN70774
            }
        }
        return $null
    }
    [object] addItemToBasket_0() {
        try {
            $anyType = [BasketRequestHelperFactory]::new().jinit_BasketRequestHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('addItemToBasket', $null)
            $emptyBoolean = $method.invoke_2($anyType, $null)
            return $emptyBoolean.booleanValue_0()
        } catch {
            $jcaughtN71245 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71245, [LicensingException])) {
                $e = $jcaughtN71245
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71245, [Exception])) {
                $e = $jcaughtN71245
            $error_ = 'Failed to add item from Basket'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'addItemToBasket()', $e)
            }
            return $false
            } else {
                throw $jcaughtN71245
            }
        }
        return $null
    }
    [object] removeItemFromBasket_0() {
        try {
            $anyType = [BasketRequestHelperFactory]::new().jinit_BasketRequestHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('removeItemFromBasket', $null)
            $emptyBoolean = $method.invoke_2($anyType, $null)
            return $emptyBoolean.booleanValue_0()
        } catch {
            $jcaughtN71747 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71747, [LicensingException])) {
                $e = $jcaughtN71747
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71747, [Exception])) {
                $e = $jcaughtN71747
            $error_ = 'Failed to remove item from Basket'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'removeItemFromBasket()', $e)
            }
            return $false
            } else {
                throw $jcaughtN71747
            }
        }
        return $null
    }
    [object] adjustBasket_0() {
        try {
            $anyType = [BasketRequestHelperFactory]::new().jinit_BasketRequestHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('adjustBasket', $null)
            $emptyBoolean = $method.invoke_2($anyType, $null)
            return $emptyBoolean.booleanValue_0()
        } catch {
            $jcaughtN72249 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72249, [LicensingException])) {
                $e = $jcaughtN72249
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN72249, [Exception])) {
                $e = $jcaughtN72249
            $error_ = 'Failed to Adjust Basket'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'adjustBasket()', $e)
            }
            return $false
            } else {
                throw $jcaughtN72249
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.command))) {
                $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
                $this.propertiesHashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
                if (($this.command.compareTo_1([BasketData]::INSERT) -eq 0)) {
                    if ((-not $this.addItemToBasket_0())) {
                        $this.pageContext.getOut_0().println_1('Item is not currently being sold.<p/>')
                    }
                } elseif (($this.command.compareTo_1([BasketData]::DELETE) -eq 0)) {
                    $this.removeItemFromBasket_0()
                } elseif (($this.command.compareTo_1([BasketData]::ADJUST) -eq 0)) {
                    $this.adjustBasket_0()
                } elseif (($this.command.compareTo_1([BasketData]::ISEMPTY) -eq 0)) {
                    if ($this.isBasketEmpty_0()) {
                        return $this.EVAL_BODY_INCLUDE
                    } else {
                        return [JR]::getStatic([BasketTag], 'SKIP_BODY')
                    }
                }
            }
            return [JR]::getStatic([BasketTag], 'SKIP_BODY')
        } catch {
            $jcaughtN72751 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72751, [LicensingException])) {
                $e = $jcaughtN72751
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BasketTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN72751, [Exception])) {
                $e = $jcaughtN72751
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BasketTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN72751
            }
        }
        return $null
    }
}


