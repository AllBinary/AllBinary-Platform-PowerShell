# Generated Code Do Not Modify
# package admin.tags

class CategoryTag : TableTag {
    [object] $logUtil = $null
    [object] $xsl = $null

    [void] initFields_CategoryTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CategoryTag_0() {
        $this.jinit_TableTag_0()
        $this.initFields_CategoryTag()
        $this.setTagHelperFactory_1([CategoryHelperFactory]::new().jinit_CategoryHelperFactory_0())
        $this.setTagRequestHelperFactory_1([CategoryRequestHelperFactory]::new().jinit_CategoryRequestHelperFactory_0())
        return $this
    }
    [void] setXsl_1($value) {
        $this.xsl = $value
    }
    [object] viewCategory_0() {
        try {
            $anyType = [CategoryRequestHelperFactory]::new().jinit_CategoryRequestHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2('viewCategory', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70194 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70194, [LicensingException])) {
                $e = $jcaughtN70194
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70194, [Exception])) {
                $e = $jcaughtN70194
            $error_ = 'Failed to view a Category'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'viewCategory()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70194
            }
        }
        return $null
    }
    [object] viewCategories_0() {
        try {
            $anyType = [CategoryRequestHelperFactory]::new().jinit_CategoryRequestHelperFactory_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2('viewCategories', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN70731 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70731, [LicensingException])) {
                $e = $jcaughtN70731
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70731, [Exception])) {
                $e = $jcaughtN70731
            $error_ = 'Failed to view a Categories'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'viewCategories()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70731
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().TEMPLATEFILENAME, $this.xsl)
                    if (($this.getCommand_0().compareTo_1([CategoryData]::getInstance_0().VIEW) -eq 0)) {
                        $output = $this.viewCategory_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1($output)
                        }
                    } elseif (($this.getCommand_0().compareTo_1([CategoryData]::getInstance_0().VIEW) -eq 0)) {
                        $output = $this.viewCategories_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1($output)
                        }
                    } else {
                        return ([TableTag]$this).doStartTag_0()
                    }
                }
            }
            return [JR]::getStatic([CategoryTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71268 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71268, [LicensingException])) {
                $e = $jcaughtN71268
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([CategoryTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71268, [Exception])) {
                $e = $jcaughtN71268
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([CategoryTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71268
            }
        }
        return $null
    }
}


