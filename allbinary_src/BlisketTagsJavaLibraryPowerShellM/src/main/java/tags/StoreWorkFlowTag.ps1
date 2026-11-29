# Generated Code Do Not Modify
# package tags

class StoreWorkFlowTag : HelperTag {
    [object] $logUtil = $null
    [object] $viewName = $null
    [object] $viewFile = $null

    [void] initFields_StoreWorkFlowTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreWorkFlowTag_0() {
        $this.jinit_HelperTag_1([StoreTagWorkFlowHelperFactory]::new().jinit_StoreTagWorkFlowHelperFactory_0())
        $this.initFields_StoreWorkFlowTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [void] setName_1($value) {
        $this.viewName = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().NAME, $this.viewName)
    }
    [object] process_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.PROCESS)
            }
            $helperClass = [JR]::getClass($this.getHelper_0())
            $method = $helperClass.getMethod_2($this.commonStrings.PROCESS, $null)
            $result = $method.invoke_2($this.getHelper_0(), $null)
            return $result.intValue_0()
        } catch {
            $jcaughtN70103 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70103, [Exception])) {
                $e = $jcaughtN70103
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70103
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.tagStrings.DO_START_TAG)
            }
            $this.setHelper_0()
            return $this.process_0()
        } catch {
            $jcaughtN70667 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70667, [LicensingException])) {
                $e = $jcaughtN70667
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreWorkFlowTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN70667, [Exception])) {
                $e = $jcaughtN70667
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreWorkFlowTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN70667
            }
        }
        return $null
    }
}


