# Generated Code Do Not Modify
# package views.business.context.modules.storefront.generator

class PreviewGeneratorStoreFrontContextView : GeneratorStoreFrontContextView {
    [object] $logUtil = $null

    [void] initFields_PreviewGeneratorStoreFrontContextView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PreviewGeneratorStoreFrontContextView_1($transformInfoInterface_l) {
        $this.jinit_GeneratorStoreFrontContextView_1($transformInfoInterface_l)
        $this.initFields_PreviewGeneratorStoreFrontContextView()
        return $this
    }
    [object] view_0() {
        try {
            $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
            $httpTransformInfoInterface.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().PARTIAL, ([CommonSeps]::getInstance_0().SPACE + [TransformInfosData]::getInstance_0().PREVIEW))
            return $this.view_1([TransformInfosData]::getInstance_0().PREVIEW)
        } catch {
            $jcaughtN69801 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69801, [Exception])) {
                $e = $jcaughtN69801
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69801
            }
        }
        return $null
    }
}


