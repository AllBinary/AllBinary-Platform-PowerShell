# Generated Code Do Not Modify
# package admin.tags

class CustomLoaderTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $command = $null
    [object] $webappPath = $null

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
            $urlGlobals = [AppUrlGlobals]::new().jinit_AppUrlGlobals_0()
            $urlGlobals.setWebappPath_1($this.webappPath)
            [URLGLOBALS]::init_1($urlGlobals)
        } catch {
            $jcaughtN69121 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69121, [Exception])) {
                $e = $jcaughtN69121
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setCustomLoaderWebappPath()', $e)
            }
            } else {
                throw $jcaughtN69121
            }
        }
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.tagStrings.DO_START_TAG)
            }
            if ((-not [JR]::isNull($this.command))) {
                if (($this.command.compareTo_1([GLOBALS2]::SET) -eq 0)) {
                    $this.setCustomLoaderWebappPath_0()
                }
            }
            return [JR]::getStatic([CustomLoaderTag], 'SKIP_BODY')
        } catch {
            $jcaughtN69425 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69425, [LicensingException])) {
                $e = $jcaughtN69425
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([CustomLoaderTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN69425, [Exception])) {
                $e = $jcaughtN69425
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([CustomLoaderTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN69425
            }
        }
        return $null
    }
}


