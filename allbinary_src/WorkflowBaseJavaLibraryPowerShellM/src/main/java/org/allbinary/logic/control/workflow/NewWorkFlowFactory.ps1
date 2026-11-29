# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow

class NewWorkFlowFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static NewWorkFlowFactory() {
        [NewWorkFlowFactory]::instance = [NewWorkFlowFactory]::new().jinit_NewWorkFlowFactory_0()
    }

    [void] initFields_NewWorkFlowFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [NewWorkFlowFactory]::instance
        return $null
    }
    [object] jinit_NewWorkFlowFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NewWorkFlowFactory()
        return $this
    }
    [object] getInstance_3($abeClientInformation, $hashMap, $pageContext) {
        try {
            $className = $hashMap.get_1([DynamicObjectData]::NAME)
            $params = [object[]]::new(2)
            $classes = [object[]]::new(2)
            $classes[0] = [JR]::getClass($hashMap)
            $classes[1] = [AbeFactory]::getInstance_0().getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext')
            $params[0] = $hashMap
            $params[1] = $pageContext
            $anyType = [AbeFactory]::getInstance_0().getInstance_4($abeClientInformation, $className, $classes, $params)
            return [WorkFlowWrapper]::new().jinit_WorkFlowWrapper_1($anyType)
        } catch {
            $jcaughtN69806 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69806, [LicensingException])) {
                $e = $jcaughtN69806
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getInstance(HashMap)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN69806, [Exception])) {
                $e = $jcaughtN69806
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getInstance(HashMap)', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69806
            }
        }
        return $null
    }
    [object] getInstance_2($abeClientInformation, $className) {
        try {
            $stringUtil = [StringUtil]::getInstance_0()
            if (((-not [JR]::isNull($className)) -and ($className.compareTo_1($stringUtil.EMPTY_STRING) -ne 0))) {
                $anyType = [AbeFactory]::getInstance_0().getInstance_4($abeClientInformation, $className, $null, $null)
                return [WorkFlowWrapper]::new().jinit_WorkFlowWrapper_1($anyType)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('No WorkFlow ClassName'))
            }
        } catch {
            $jcaughtN70914 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70914, [LicensingException])) {
                $e = $jcaughtN70914
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70914, [Exception])) {
                $e = $jcaughtN70914
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70914
            }
        }
        return $null
    }
}


