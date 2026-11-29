# Generated Code Do Not Modify
# package tags.workflow.processing.basic

class BasicWorkFlowTag : StoreWorkFlowTag {
    [object] $logUtil = $null

    [void] initFields_BasicWorkFlowTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicWorkFlowTag_0() {
        $this.jinit_StoreWorkFlowTag_0()
        $this.initFields_BasicWorkFlowTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.tagStrings.DO_START_TAG)
            }
            $this.getPropertiesHashMap_0().put_2([DynamicObjectData]::NAME, 'workflows.template.data.BasicStoreWorkFlow')
            return ([StoreWorkFlowTag]$this).doStartTag_0()
        } catch {
            $jcaughtN68706 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68706, [Exception])) {
                $e = $jcaughtN68706
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([BasicWorkFlowTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN68706
            }
        }
        return $null
    }
}


