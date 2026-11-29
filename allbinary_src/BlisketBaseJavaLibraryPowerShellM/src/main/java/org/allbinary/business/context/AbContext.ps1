# Generated Code Do Not Modify
# package org.allbinary.business.context

class AbContext : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $propertiesHashMap = $null
    [object] $pageContext = $null

    [void] initFields_AbContext() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AbContext_2($propertiesHashMap_l, $pageContext_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbContext()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Properties HashMap: ' + $propertiesHashMap_l.toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.propertiesHashMap = $propertiesHashMap_l
        $this.pageContext = $pageContext_l
        return $this
    }
    [object] getWeblisketSession_0() {
        return [WeblisketSession]::new().jinit_WeblisketSession_2($this.propertiesHashMap, $this.pageContext)
        return $null
    }
    [object] getPageContext_0() {
        return $this.pageContext
        return $null
    }
    [object] getPropertiesHashMap_0() {
        return $this.propertiesHashMap
        return $null
    }
}


