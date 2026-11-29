# Generated Code Do Not Modify
# package tags

class StoreValidationTransformTag : ValidationTransformTag {
    [object] $logUtil = $null
    [object] $storeName = $null

    [void] initFields_StoreValidationTransformTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreValidationTransformTag_0() {
        $this.jinit_ValidationTransformTag_0()
        $this.initFields_StoreValidationTransformTag()
        return $this
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
        $this.getPropertiesHashMap_0().put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3('Tag Start', $this, $this.tagStrings.DO_START_TAG)
            }
            return ([ValidationTransformTag]$this).doStartTag_0()
        } catch {
            $jcaughtN69157 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69157, [Exception])) {
                $e = $jcaughtN69157
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([StoreValidationTransformTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN69157
            }
        }
        return $null
    }
}


