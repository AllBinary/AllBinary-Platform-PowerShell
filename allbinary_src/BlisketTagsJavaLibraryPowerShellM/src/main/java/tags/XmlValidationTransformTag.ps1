# Generated Code Do Not Modify
# package tags

class XmlValidationTransformTag : TransformTag {
    [object] $logUtil = $null

    [void] initFields_XmlValidationTransformTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_XmlValidationTransformTag_0() {
        $this.jinit_TransformTag_0()
        $this.initFields_XmlValidationTransformTag()
        return $this
    }
    [object] isValid_0() {
        try {
            $helperClass = [JR]::getClass($this.getHelper_0())
            $method = $helperClass.getMethod_2($this.commonStrings.IS_VALID, $null)
            $result = $method.invoke_2($this.getHelper_0(), $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN69673 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69673, [Exception])) {
                $e = $jcaughtN69673
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.IS_VALID, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69673
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            $this.setHelper_0()
            if ($this.isValid_0()) {
                ([TransformTag]$this).doStartTag_0()
                return $this.EVAL_BODY_INCLUDE
            } else {
                ([TransformTag]$this).doStartTag_0()
                return $this.SKIP_BODY
            }
        } catch {
            $jcaughtN70104 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70104, [LicensingException])) {
                $e = $jcaughtN70104
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([XmlValidationTransformTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN70104, [Exception])) {
                $e = $jcaughtN70104
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([XmlValidationTransformTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN70104
            }
        }
        return $null
    }
}


