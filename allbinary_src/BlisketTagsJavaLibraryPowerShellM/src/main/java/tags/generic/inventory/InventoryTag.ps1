# Generated Code Do Not Modify
# package tags.generic.inventory

class InventoryTag : StoreValidationTransformTag {
    [object] $logUtil = $null

    [void] initFields_InventoryTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InventoryTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_InventoryTag()
        return $this
    }
    [void] search_0() {
        try {
            $anyType = [InventoryHelperFactory]::new().jinit_InventoryHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('search', $null)
            $result = $method.invoke_2($anyType, $null)
            $this.pageContext.getOut_0().print_1($result)
        } catch {
            $jcaughtN70473 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70473, [LicensingException])) {
                $e = $jcaughtN70473
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70473, [Exception])) {
                $e = $jcaughtN70473
            $error_ = 'Failed to search Inventory by keyword'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'search()', $e)
            }
            try {
                $this.pageContext.getOut_0().print_1(($error_ + '<br>'))
                $this.pageContext.getOut_0().print_1((('Exception: ' + [JR]::str($e)) + '<br>'))
            } catch {
                $jcaughtN70962 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70962, [Exception])) {
                    $e2 = $jcaughtN70962
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LICENSINGERROR)) {
                    $this.logUtil.put_4('Exception in Exception Handling', $this, 'search()', $e)
                }
                } else {
                    throw $jcaughtN70962
                }
            }
            } else {
                throw $jcaughtN70473
            }
        }
    }
    [void] viewSummary_0() {
        try {
            $anyType = [InventoryHelperFactory]::new().jinit_InventoryHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2('viewSummary', $null)
            $result = $method.invoke_2($anyType, $null)
            $this.pageContext.getOut_0().print_1($result)
        } catch {
            $jcaughtN71274 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71274, [LicensingException])) {
                $e = $jcaughtN71274
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71274, [Exception])) {
                $e = $jcaughtN71274
            $error_ = 'Failed to View Summary'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'viewSummary()', $e)
            }
            try {
                $this.pageContext.getOut_0().print_1(($error_ + '<br>'))
                $this.pageContext.getOut_0().print_1((('Exception: ' + [JR]::str($e)) + '<br>'))
            } catch {
                $jcaughtN71763 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN71763, [Exception])) {
                    $e2 = $jcaughtN71763
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LICENSINGERROR)) {
                    $this.logUtil.put_4('Exception in Exception Handling', $this, 'viewSummary())', $e)
                }
                } else {
                    throw $jcaughtN71763
                }
            }
            } else {
                throw $jcaughtN71274
            }
        }
    }
    [object] doStartTag_0() {
        try {
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::SEARCH) -eq 0)) {
                    $this.setName_1('Basic Search Inventory View')
                    $this.setObjectFile_1('views.generic.inventory.AutoSearchValidationInventoryView')
                    $this.search_0()
                    return [JR]::getStatic([InventoryTag], 'EVAL_BODY_INCLUDE')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEWSUMMARY) -eq 0)) {
                    $this.setName_1('Basic Inventory View')
                    $this.setObjectFile_1('views.generic.inventory.AutoValidationInventoryView')
                    $this.viewSummary_0()
                    return [JR]::getStatic([InventoryTag], 'EVAL_BODY_INCLUDE')
                } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                    $this.setName_1('Basic Inventory View')
                    $this.setObjectFile_1('views.generic.inventory.AutoValidationInventoryView')
                    return ([StoreValidationTransformTag]$this).doStartTag_0()
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN72075 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72075, [LicensingException])) {
                $e = $jcaughtN72075
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([InventoryTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN72075, [Exception])) {
                $e = $jcaughtN72075
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([InventoryTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN72075
            }
        }
        return $null
    }
}


