# Generated Code Do Not Modify
# package tags

class HelperTag : PropertiesTag {
    [object] $logUtil = $null
    [object] $tagHelperFactoryInterface = $null
    [object] $anyType = $null

    [void] initFields_HelperTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_HelperTag_1($tagHelperFactoryInterface_l) {
        $this.jinit_PropertiesTag_0()
        $this.initFields_HelperTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.tagHelperFactoryInterface = $tagHelperFactoryInterface_l
        return $this
    }
    [void] setHelper_0() {
        if (([JR]::isNull($this.anyType))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3(("Creating TagHelper with: `n" + $this.getPropertiesHashMap_0().toString_0()), $this, 'doStartTag')
            }
            $this.anyType = $this.tagHelperFactoryInterface.getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
        }
    }
    [object] getHelper_0() {
        return $this.anyType
        return $null
    }
    [object] doEndTag_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3('Tag Ended', $this, 'doEndTag')
        }
        $this.anyType = $null
        return ([PropertiesTag]$this).doEndTag_0()
        return $null
    }
}


