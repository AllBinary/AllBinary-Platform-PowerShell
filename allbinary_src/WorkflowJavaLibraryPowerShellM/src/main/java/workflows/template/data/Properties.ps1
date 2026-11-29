# Generated Code Do Not Modify
# package workflows.template.data

class Properties : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $propertiesHashMap = $null

    [void] initFields_Properties() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_Properties_0() {
        $this.jinit_JObject_0()
        $this.initFields_Properties()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3('Start/Tag', $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        return $this
    }
    [object] getPropertiesHashMap_0() {
        return $this.propertiesHashMap
        return $null
    }
    [object] doEndTag_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3('Tag Ended', $this, 'doEndTag')
        }
        $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        return [TagSupport]::EVAL_PAGE
        return $null
    }
}


