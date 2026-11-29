# Generated Code Do Not Modify
# package admin.tags

class PaymentProcessTag : StoreValidationTransformTag {
    [object] $logUtil = $null

    [void] initFields_PaymentProcessTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentProcessTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_PaymentProcessTag()
        return $this
    }
    [object] process_0() {
        try {
            $anyType = [PaymentProcessHelperFactory]::new().jinit_PaymentProcessHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2($this.commonStrings.PROCESS, $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70172 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70172, [LicensingException])) {
                $e = $jcaughtN70172
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().LICENSINGERROR)) {
                $this.logUtil.put_4('LicensingException', $this, $this.commonStrings.PROCESS, $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70172, [Exception])) {
                $e = $jcaughtN70172
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70172
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if (((($this.getCommand_0().compareTo_1([GLOBALS2]::AUTHORIZEORDEREVALBODYONERROR) -eq 0) -or ($this.getCommand_0().compareTo_1([GLOBALS2]::AUTHORIZEORDERANDEVALBODY) -eq 0)) -or ($this.getCommand_0().compareTo_1([GLOBALS2]::AUTHORIZEFORMEVALBODYONERROR) -eq 0))) {
                $this.pageContext.getOut_0().print_1(([JR]::str($this.process_0()) + '<br />'))
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::AUTHORIZEORDEREVALBODYONERROR) -eq 0)) {
                    return $this.SKIP_BODY
                } else {
                    return $this.EVAL_BODY_INCLUDE
                }
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such Payment Processing Command'))
            }
        } catch {
            $jcaughtN70835 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70835, [Exception])) {
                $e = $jcaughtN70835
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([PaymentProcessTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN70835
            }
        }
        return $null
    }
}


