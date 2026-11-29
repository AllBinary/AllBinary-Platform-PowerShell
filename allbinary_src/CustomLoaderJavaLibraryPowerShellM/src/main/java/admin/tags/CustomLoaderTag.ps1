# Generated Code Do Not Modify
# package admin.tags

class CustomLoaderTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $command = $null
    [object] $webappPath = $null
    [object] $propertiesHashMap = $null

    [void] initFields_CustomLoaderTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CustomLoaderTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_CustomLoaderTag()
        return $this
    }
    [void] setCommand_1($command_l) {
        $this.command = $command_l
    }
    [void] setWebappPath_1($value) {
        $this.webappPath = $value
    }
    [void] setCustomLoaderWebappPath_0() {
        try {
            $anyType = [CustomLoaderHelperFactory]::new().jinit_CustomLoaderHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $methodParams = [object[]]@(,([JR]::getClass($this.webappPath)))
            $methodArgs = [object[]]@(,($this.webappPath))
            $setMethod = $helperClass.getMethod_2('setWebappPath', $methodParams)
            $setMethod.invoke_2($anyType, $methodArgs)
        } catch {
            $jcaughtN70957 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70957, [LicensingException])) {
                $e = $jcaughtN70957
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70957, [Exception])) {
                $e = $jcaughtN70957
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setCustomLoaderWebappPath()', $e)
            }
            } else {
                throw $jcaughtN70957
            }
        }
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.tagStrings.DO_START_TAG)
            }
            if ((-not [JR]::isNull($this.command))) {
                $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
                if (($this.command.compareTo_1([GLOBALS2]::SET) -eq 0)) {
                    $this.setCustomLoaderWebappPath_0()
                }
            }
            return [JR]::getStatic([CustomLoaderTag], 'SKIP_BODY')
        } catch {
            $jcaughtN71514 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71514, [LicensingException])) {
                $e = $jcaughtN71514
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([CustomLoaderTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71514, [Exception])) {
                $e = $jcaughtN71514
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([CustomLoaderTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71514
            }
        }
        return $null
    }
}


