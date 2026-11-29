# Generated Code Do Not Modify
# package admin.tags

class PaymentGatewayTag : TableTag {
    [object] $logUtil = $null

    [void] initFields_PaymentGatewayTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PaymentGatewayTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_PaymentGatewayTag()
        $this.setTagHelperFactory_1([PaymentGatewayHelperFactory]::new().jinit_PaymentGatewayHelperFactory_0())
        $this.setTagRequestHelperFactory_1([PaymentGatewayHelperFactory]::new().jinit_PaymentGatewayHelperFactory_0())
        return $this
    }
    [object] process_0() {
        try {
            $anyType = [PaymentGatewayHelperFactory]::new().jinit_PaymentGatewayHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2($this.commonStrings.PROCESS, $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70136 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70136, [LicensingException])) {
                $e = $jcaughtN70136
            $this.logUtil.put_4('LicensingException', $this, $this.commonStrings.PROCESS, $e)
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70136, [Exception])) {
                $e = $jcaughtN70136
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70136
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if (((($this.getCommand_0().compareTo_1([GLOBALS2]::AUTHORIZEORDEREVALBODYONERROR) -eq 0) -or ($this.getCommand_0().compareTo_1([GLOBALS2]::AUTHORIZEORDERANDEVALBODY) -eq 0)) -or ($this.getCommand_0().compareTo_1([GLOBALS2]::AUTHORIZEFORMEVALBODYONERROR) -eq 0))) {
                    $output = $this.process_0()
                    if ($true) {
                        $this.pageContext.getOut_0().print_1(($output + '<br />'))
                    }
                    if (($this.getCommand_0().compareTo_1([GLOBALS2]::AUTHORIZEORDEREVALBODYONERROR) -eq 0)) {
                        return $this.SKIP_BODY
                    } else {
                        return $this.EVAL_BODY_INCLUDE
                    }
                } else {
                    return ([TableTag]$this).doStartTag_0()
                }
            }
            return [JR]::getStatic([PaymentGatewayTag], 'SKIP_BODY')
        } catch {
            $jcaughtN70737 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70737, [Exception])) {
                $e = $jcaughtN70737
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([PaymentGatewayTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN70737
            }
        }
        return $null
    }
}


