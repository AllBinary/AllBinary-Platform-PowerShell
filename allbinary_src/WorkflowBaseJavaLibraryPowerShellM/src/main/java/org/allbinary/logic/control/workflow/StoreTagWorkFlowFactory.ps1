# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow

class StoreTagWorkFlowFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static StoreTagWorkFlowFactory() {
        [StoreTagWorkFlowFactory]::instance = [StoreTagWorkFlowFactory]::new().jinit_StoreTagWorkFlowFactory_0()
    }

    [void] initFields_StoreTagWorkFlowFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [StoreTagWorkFlowFactory]::instance
        return $null
    }
    [object] jinit_StoreTagWorkFlowFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreTagWorkFlowFactory()
        return $this
    }
    [object] getInstance_3($abeClientInformation, $propertiesHashMap, $pageContext) {
        try {
            $workFlowClassName = $propertiesHashMap.get_1([DynamicObjectData]::NAME)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Creating WorkFlow: ')
                $stringBuffer.append_1($workFlowClassName)
                $stringBuffer.append_1('->')
                $stringBuffer.append_1([JR]::getClass([StoreTagWorkFlowFactory]::instance).getName_0())
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $commonStrings.GET_INSTANCE)
            }
            $params = [object[]]::new(2)
            $classes = [object[]]::new(2)
            $classes[0] = [JR]::getClass($propertiesHashMap)
            $classes[1] = [AbeFactory]::getInstance_0().getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext')
            $params[0] = $propertiesHashMap
            $params[1] = $pageContext
            return [AbeFactory]::getInstance_0().getInstance_4($abeClientInformation, $workFlowClassName, $classes, $params)
        } catch {
            $jcaughtN69688 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69688, [LicensingException])) {
                $e = $jcaughtN69688
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $workFlowClassName = $propertiesHashMap.get_1([DynamicObjectData]::NAME)
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Error Creating WorkFlow: ')
                $stringBuffer.append_1($workFlowClassName)
                $stringBuffer.append_1('->')
                $stringBuffer.append_1([JR]::getClass([StoreTagWorkFlowFactory]::instance).getName_0())
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($stringBuffer.toString_0(), $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN69688, [Exception])) {
                $e = $jcaughtN69688
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $workFlowClassName = $propertiesHashMap.get_1([DynamicObjectData]::NAME)
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Error Creating WorkFlow: ')
                $stringBuffer.append_1($workFlowClassName)
                $stringBuffer.append_1('->')
                $stringBuffer.append_1([JR]::getClass([StoreTagWorkFlowFactory]::instance).getName_0())
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($stringBuffer.toString_0(), $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69688
            }
        }
        return $null
    }
}


