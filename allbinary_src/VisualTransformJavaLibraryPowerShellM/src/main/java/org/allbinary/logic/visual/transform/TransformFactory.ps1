# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform

class TransformFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    static [object] $instance = $null

    static TransformFactory() {
        [TransformFactory]::instance = [TransformFactory]::new().jinit_TransformFactory_0()
    }

    [void] initFields_TransformFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformFactory]::instance
        return $null
    }
    [object] jinit_TransformFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformFactory()
        return $this
    }
    [object] getInstance_3([object]$abeClientInformation, [string]$viewName, [object]$ownerTransformInfoInterface) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3(('Creating Transform: ' + $viewName), $this, $this.commonStrings.GET_INSTANCE)
            }
            $ownerTransformInfoHttpInterface = $ownerTransformInfoInterface
            $transformInfoEntity = [TransformInfoEntityBuilder]::getInstance_0()
            $transformInfoInterface = $transformInfoEntity.get_3($viewName, $ownerTransformInfoHttpInterface.getPropertiesHashMap_0(), $ownerTransformInfoHttpInterface.getPageContext_0())
            if (([JR]::isNull($transformInfoInterface))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View In DB: ' + $viewName)))
            }
            $transformInfoInterface.setChild_0()
            $anyType = [TransformInfoObjectFactory]::getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3(('Created Transform: ' + $viewName), $this, $this.commonStrings.GET_INSTANCE)
            }
            return $anyType
        } catch {
            $jcaughtN73363 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73363, [Exception])) {
                $e = $jcaughtN73363
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73363
            }
        }
        return $null
    }
    [object] getInstance_3([object]$abeClientInformation, [object]$propertiesHashMap, [object]$pageContext) {
        try {
            $transformInfoData = [TransformInfoData]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3(('Creating Transform: ' + [JR]::str($propertiesHashMap.get_1($transformInfoData.NAME))), $this, $this.commonStrings.GET_INSTANCE)
            }
            $transformInfoEntity = [TransformInfoEntityBuilder]::getInstance_0()
            $transformInfoInterface = $transformInfoEntity.get_3($propertiesHashMap.get_1($transformInfoData.NAME), $propertiesHashMap, $pageContext)
            if ((-not [JR]::isNull($transformInfoInterface))) {
                $transformInfoInterface.override_1($propertiesHashMap)
            } else {
                $transformInfoInterface = [TransformInfoHttpFactory]::getInstance_2($propertiesHashMap, $pageContext)
            }
            $anyType = [TransformInfoObjectFactory]::getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3(('Created Transform: ' + [JR]::str($propertiesHashMap.get_1($transformInfoData.NAME))), $this, $this.commonStrings.GET_INSTANCE)
            }
            return $anyType
        } catch {
            $jcaughtN74293 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74293, [Exception])) {
                $e = $jcaughtN74293
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Failed To Get Instance: ')
                $stringBuffer.append_1($propertiesHashMap.get_1([TransformInfoData]::getInstance_0().NAME))
                $stringBuffer.append_1('->TransformFactory')
                $this.logUtil.put_4($stringBuffer.toString_0(), $this, $this.commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN74293
            }
        }
        return $null
    }
    [object] getInstance_2($abeClientInformation, $transformInfoInterface) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3(('Creating Transform: ' + $transformInfoInterface.getName_0()), $this, 'getInstance(TransformInfoInterface)')
            }
            $anyType = [TransformInfoObjectFactory]::getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $this.logUtil.putF_3(('Created Transform: ' + $transformInfoInterface.getName_0()), $this, 'getInstance(TransformInfoInterface)')
            }
            return $anyType
        } catch {
            $jcaughtN75523 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75523, [Exception])) {
                $e = $jcaughtN75523
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getInstance(TransformInfoInterface)', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN75523
            }
        }
        return $null
    }
}


