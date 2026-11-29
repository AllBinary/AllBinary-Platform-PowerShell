# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow

class DbWorkFlowFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static DbWorkFlowFactory() {
        [DbWorkFlowFactory]::instance = [DbWorkFlowFactory]::new().jinit_DbWorkFlowFactory_0()
    }

    [void] initFields_DbWorkFlowFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [DbWorkFlowFactory]::instance
        return $null
    }
    [object] jinit_DbWorkFlowFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DbWorkFlowFactory()
        return $this
    }
    [object] getInstance_2($abeClientInformation, $hashMap) {
        try {
            $className = $hashMap.get_1([DynamicObjectData]::NAME)
            $params = [object[]]::new(1)
            $classes = [object[]]::new(1)
            $classes[0] = [JR]::getClass($hashMap)
            $params[0] = $hashMap
            $anyType = [AbeFactory]::getInstance_0().getInstance_4($abeClientInformation, $className, $classes, $params)
            return [WorkFlowWrapper]::new().jinit_WorkFlowWrapper_1($anyType)
        } catch {
            $jcaughtN69669 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69669, [LicensingException])) {
                $e = $jcaughtN69669
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getInstance(HashMap)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN69669, [Exception])) {
                $e = $jcaughtN69669
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'getInstance(HashMap)', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69669
            }
        }
        return $null
    }
}


