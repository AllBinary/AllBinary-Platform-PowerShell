# Generated Code Do Not Modify
# package tags

class PropertiesTag : CommandTag {
    [object] $logUtil = $null
    [object] $propertiesHashMap = $null

    [void] initFields_PropertiesTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PropertiesTag_0() {
        $this.jinit_CommandTag_0()
        $this.initFields_PropertiesTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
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
        return [JR]::getStatic([PropertiesTag], 'EVAL_PAGE')
        return $null
    }
}


