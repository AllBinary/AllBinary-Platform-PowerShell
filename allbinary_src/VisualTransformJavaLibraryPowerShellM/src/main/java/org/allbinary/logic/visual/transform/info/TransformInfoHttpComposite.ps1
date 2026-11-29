# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoHttpComposite : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $transformInfoInterface = $null

    [void] initFields_TransformInfoHttpComposite() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_TransformInfoHttpComposite_1($transformInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoHttpComposite()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.transformInfoInterface = $transformInfoInterface_l
        return $this
    }
    [object] getTransformInfoInterface_0() {
        return $this.transformInfoInterface
        return $null
    }
    [object] getWeblisketSession_0() {
        return [WeblisketSession]::new().jinit_WeblisketSession_2($this.getPropertiesHashMap_0(), $this.getPageContext_0())
        return $null
    }
    [object] getPageContext_0() {
        return $this.transformInfoInterface.getPageContext_0()
        return $null
    }
    [object] getPropertiesHashMap_0() {
        return $this.transformInfoInterface.getPropertiesHashMap_0()
        return $null
    }
}


