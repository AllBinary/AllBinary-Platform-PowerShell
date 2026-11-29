# Generated Code Do Not Modify
# package admin.tags

class StaticPagesTag : TableTag {
    [object] $logUtil = $null
    [object] $xslFile = $null

    [void] initFields_StaticPagesTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StaticPagesTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_StaticPagesTag()
        $this.setTagHelperFactory_1([StaticPagesHelperFactory]::new().jinit_StaticPagesHelperFactory_0())
        $this.setTagRequestHelperFactory_1([StaticPagesRequestHelperFactory]::new().jinit_StaticPagesRequestHelperFactory_0())
        return $this
    }
    [void] setXsl_1($value) {
        $this.xslFile = $value
    }
    [object] generateStaticPages_0() {
        try {
            $anyType = [StaticPagesRequestHelperFactory]::new().jinit_StaticPagesRequestHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2('generateStaticPages', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70253 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70253, [LicensingException])) {
                $e = $jcaughtN70253
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70253, [Exception])) {
                $e = $jcaughtN70253
            $error_ = 'Failed to generate staticpages table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'generateStaticPages()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70253
            }
        }
        return $null
    }
    [object] makePublic_0() {
        try {
            $anyType = [StaticPagesRequestHelperFactory]::new().jinit_StaticPagesRequestHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2('makePublic', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70794 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70794, [LicensingException])) {
                $e = $jcaughtN70794
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70794, [Exception])) {
                $e = $jcaughtN70794
            $error_ = 'Failed to makePublic'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'makePublic()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70794
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    if (($this.getCommand_0().compareTo_1([SearchData]::GENERATESTATICPAGES) -eq 0)) {
                        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().TEMPLATEFILENAME, $this.xslFile)
                        $output = $this.generateStaticPages_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1($output)
                        }
                    } elseif (($this.getCommand_0().compareTo_1([SearchData]::MAKEPUBLIC) -eq 0)) {
                        $output = $this.makePublic_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1($output)
                        }
                    } else {
                        return ([TableTag]$this).doStartTag_0()
                    }
                }
            }
            return [JR]::getStatic([StaticPagesTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71331 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71331, [LicensingException])) {
                $e = $jcaughtN71331
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StaticPagesTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71331, [Exception])) {
                $e = $jcaughtN71331
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StaticPagesTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71331
            }
        }
        return $null
    }
}


