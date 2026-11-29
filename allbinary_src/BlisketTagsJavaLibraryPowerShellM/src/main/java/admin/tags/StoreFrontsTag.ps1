# Generated Code Do Not Modify
# package admin.tags

class StoreFrontsTag : TableTag {
    [object] $logUtil = $null

    [void] initFields_StoreFrontsTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontsTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_StoreFrontsTag()
        $this.setTagHelperFactory_1([StoreFrontsHelperFactory]::new().jinit_StoreFrontsHelperFactory_0())
        $this.setTagRequestHelperFactory_1([StoreFrontsRequestHelperFactory]::new().jinit_StoreFrontsRequestHelperFactory_0())
        return $this
    }
    [object] generateSelect_0() {
        try {
            $anyType = $this.getTagHelperFactoryInterface_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('generateSelect', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN69803 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69803, [LicensingException])) {
                $e = $jcaughtN69803
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN69803, [Exception])) {
                $e = $jcaughtN69803
            $error_ = 'Failed to generate storefronts select'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateSelect()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN69803
            }
        }
        return $null
    }
    [object] install_0() {
        try {
            $anyType = $this.getTagRequestHelperFactoryInterface_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('install', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70301 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70301, [LicensingException])) {
                $e = $jcaughtN70301
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70301, [Exception])) {
                $e = $jcaughtN70301
            $error_ = 'Failed to generate storefronts select'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateSelect()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70301
            }
        }
        return $null
    }
    [object] sendStoreCreatedEmails_0() {
        try {
            $anyType = $this.getTagRequestHelperFactoryInterface_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('sendStoreCreatedEmails', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70799 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70799, [LicensingException])) {
                $e = $jcaughtN70799
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70799, [Exception])) {
                $e = $jcaughtN70799
            $error_ = 'Failed to send email'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'sendStoreCreatedEmails()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70799
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    $storeFrontData = [StoreFrontData]::getInstance_0()
                    if (($this.getCommand_0().compareTo_1($storeFrontData.SELECT) -eq 0)) {
                        $this.pageContext.getOut_0().print_1($this.generateSelect_0())
                    } elseif (($this.getCommand_0().compareTo_1($storeFrontData.INSTALL) -eq 0)) {
                        $this.getPropertiesHashMap_0().put_2('current', $this.getCurrent_0())
                        $this.getPropertiesHashMap_0().put_2('total', $this.getTotal_0())
                        if (($this.getCurrent_0().intValue_0() -eq $this.getTotal_0().intValue_0())) {
                            return [TagSupport]::EVAL_BODY_INCLUDE
                        }
                        $this.install_0()
                    } elseif (($this.getCommand_0().compareTo_1($storeFrontData.INSTALL_COMPLETE) -eq 0)) {
                        $this.sendStoreCreatedEmails_0()
                    } else {
                        return ([TableTag]$this).doStartTag_0()
                    }
                }
            }
            return [JR]::getStatic([StoreFrontsTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71297 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71297, [LicensingException])) {
                $e = $jcaughtN71297
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreFrontsTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71297, [Exception])) {
                $e = $jcaughtN71297
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreFrontsTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71297
            }
        }
        return $null
    }
}


