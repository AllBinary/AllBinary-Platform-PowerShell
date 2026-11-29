# Generated Code Do Not Modify
# package views.business.context.modules.storefront.generator

class GeneratorStoreFrontContextView : HttpStoreComponentView {
    [object] $logUtil = $null

    [void] initFields_GeneratorStoreFrontContextView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GeneratorStoreFrontContextView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_GeneratorStoreFrontContextView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] view_1($group) {
        $result = [TransformsGeneratorUtil]::getInstance_0().generateComponentsFromObjectConfig_3($this.abeClientInformation, $this.getTransformInfoInterface_0(), $group)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPEXTRAOUTPUT)) {
            return $result
        } else {
            return [StringUtil]::getInstance_0().EMPTY_STRING
        }
        return $null
    }
    [object] view_0() {
        try {
            return $this.view_1([TransformInfosData]::getInstance_0().ALL)
        } catch {
            $jcaughtN70181 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70181, [Exception])) {
                $e = $jcaughtN70181
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70181
            }
        }
        return $null
    }
}


