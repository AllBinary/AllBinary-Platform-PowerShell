# Generated Code Do Not Modify
# package tags

class ValidationTransformTag : TransformTag {
    [object] $logUtil = $null
    [object] $xslFile = $null
    [object] $logic = $false

    [void] initFields_ValidationTransformTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ValidationTransformTag_0() {
        $this.jinit_TransformTag_1([ValidatedViewHelperFactory]::new().jinit_ValidatedViewHelperFactory_0())
        $this.initFields_ValidationTransformTag()
        $this.logic = $true
        return $this
    }
    [void] setXsl_1($value) {
        $this.xslFile = $value
        $this.setTemplateFile_1($this.xslFile)
    }
    [void] setLogic_1($logic_l) {
        $this.logic = $logic_l
    }
    [object] isValid_0() {
        try {
            $helperClass = [JR]::getClass($this.getHelper_0())
            $method = $helperClass.getMethod_2($this.commonStrings.IS_VALID, $null)
            $result = $method.invoke_2($this.getHelper_0(), $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN70121 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70121, [Exception])) {
                $e = $jcaughtN70121
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.IS_VALID, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70121
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $addressHelperClass = [JR]::getClass($this.getHelper_0())
            $method = $addressHelperClass.getMethod_2('validationInfo', $null)
            $result = $method.invoke_2($this.getHelper_0(), $null)
            return $result
        } catch {
            $jcaughtN70552 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70552, [Exception])) {
                $e = $jcaughtN70552
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'validationInfo()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70552
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $request = $this.pageContext.getRequest_0()
                $stringBuffer.append_1('ValidationViewTag Start For: ')
                $stringBuffer.append_1($this.getName_0())
                $stringBuffer.append_1("`nView FIle: ")
                $stringBuffer.append_1($this.getObjectFile_0())
                $stringBuffer.append_1("`nRequest URI: ")
                $stringBuffer.append_1($request.getRequestURI_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.tagStrings.DO_START_TAG)
            }
            $this.setHelper_0()
            if ($this.isValid_0()) {
                ([TransformTag]$this).doStartTag_0()
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('View File: ')
                    $stringBuffer.append_1($this.getObjectFile_0())
                    $stringBuffer.append_1("`nLogic includes body if true=")
                    $stringBuffer.appendboolean_1($this.logic)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.tagStrings.DO_START_TAG)
                }
                if ($this.logic) {
                    return [JR]::getStatic([ValidationTransformTag], 'EVAL_BODY_INCLUDE')
                } else {
                    return [JR]::getStatic([ValidationTransformTag], 'SKIP_BODY')
                }
            } else {
                $this.pageContext.getOut_0().print_1($this.validationInfo_0())
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('View File: ')
                    $stringBuffer.append_1($this.getObjectFile_0())
                    $stringBuffer.append_1("`nisValid()=false")
                    $stringBuffer.append_1("`nLogic skips body if true=")
                    $stringBuffer.appendboolean_1($this.logic)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.tagStrings.DO_START_TAG)
                }
                if ($this.logic) {
                    return [JR]::getStatic([ValidationTransformTag], 'SKIP_BODY')
                } else {
                    return [JR]::getStatic([ValidationTransformTag], 'EVAL_BODY_INCLUDE')
                }
            }
        } catch {
            $jcaughtN70952 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70952, [LicensingException])) {
                $e = $jcaughtN70952
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ValidationTransformTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN70952, [Exception])) {
                $e = $jcaughtN70952
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ValidationTransformTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN70952
            }
        }
        return $null
    }
    [object] doEndTag_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3('Tag Ended', $this, 'doEndTag')
        }
        $this.logic = $true
        return ([TransformTag]$this).doEndTag_0()
        return $null
    }
}


