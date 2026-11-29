# Generated Code Do Not Modify
# package admin.tags

class BasicTextEmailTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $subject = $null
    [object] $body = $null

    [void] initFields_BasicTextEmailTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicTextEmailTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_BasicTextEmailTag()
        return $this
    }
    [void] setSubject_1($value) {
        $this.subject = $value
    }
    [void] setBody_1($value) {
        $this.body = $value
    }
    [object] send_0() {
        try {
            $propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $propertiesHashMap.put_2('Subject', $this.subject)
            $propertiesHashMap.put_2('Body', $this.body)
            $anyType = [BasicTextEmailHelperFactory]::new().jinit_BasicTextEmailHelperFactory_0().getInstance_2($propertiesHashMap, $this.pageContext)
            $method = [JR]::getClass($anyType).getMethod_2('send', $null)
            $method.invoke_2($anyType, $null)
            return 'Email Sent'
        } catch {
            $jcaughtN70225 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70225, [Exception])) {
                $e = $jcaughtN70225
            $error_ = 'Failed to Send Email.'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'send()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70225
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            $this.pageContext.getOut_0().print_1($this.send_0())
            return [JR]::getStatic([BasicTextEmailTag], 'SKIP_BODY')
        } catch {
            $jcaughtN70761 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70761, [Exception])) {
                $e = $jcaughtN70761
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BasicTextEmailTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN70761
            }
        }
        return $null
    }
}


