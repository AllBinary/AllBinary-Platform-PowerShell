# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template

class TransformTemplateFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransformTemplateFactory() {
        [TransformTemplateFactory]::instance = [TransformTemplateFactory]::new().jinit_TransformTemplateFactory_0()
    }

    [void] initFields_TransformTemplateFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformTemplateFactory]::instance
        return $null
    }
    [object] jinit_TransformTemplateFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformTemplateFactory()
        return $this
    }
    [object] getInstance_4($abeClientInformation, $templateName, $propertiesHashMap, $pageContext) {
        try {
            $transformInfoEntity = [TransformInfoEntityBuilder]::getInstance_0()
            $transformInfoInterface = $transformInfoEntity.get_3($templateName, $propertiesHashMap, $pageContext)
            return [TransformInfoObjectFactory]::getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface)
        } catch {
            $jcaughtN72692 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72692, [Exception])) {
                $e = $jcaughtN72692
            $error_ = 'Failed To Get Instance'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4((($error_ + $templateName) + '->TemplateFactory'), $this, 'getInstance(viewName, HashMap, PageContext)', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72692
            }
        }
        return $null
    }
}


