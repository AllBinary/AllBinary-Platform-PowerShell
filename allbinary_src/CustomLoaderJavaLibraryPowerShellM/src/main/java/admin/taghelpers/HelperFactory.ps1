# Generated Code Do Not Modify
# package admin.taghelpers

class HelperFactory : JObject {
    [object] $logUtil = $null

    [void] initFields_HelperFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_HelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HelperFactory()
        return $this
    }
    static [object] getInstance_5([object]$abeClientInformation, [string]$factoryName, [string]$className, [object]$hashMap, [object]$httpServletRequest) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            $params = [object[]]::new(2)
            $classes = [object[]]::new(2)
            $abeFactory = [AbeFactory]::getInstance_0()
            $classes[0] = [JR]::getClass($hashMap)
            $classes[1] = $abeFactory.getClass_2($abeClientInformation, 'javax.servlet.http.HttpServletRequest')
            $params[0] = $hashMap
            $params[1] = $httpServletRequest
            $anyType = $abeFactory.getInstance_4($abeClientInformation, $className, $classes, $params)
            return $anyType
        } catch {
            $jcaughtN69417 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69417, [LicensingException])) {
                $e = $jcaughtN69417
            $error_ = ((('Failed To Get Instance Args: HashMap=' + $hashMap.toString_0()) + ' HttpServletRequest=') + [JR]::str($httpServletRequest))
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $logUtil_l.put_4($error_, ($factoryName + '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN69417, [Exception])) {
                $e = $jcaughtN69417
            $error_ = 'Failed To Get Instance'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $logUtil_l.put_4($error_, ($factoryName + '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e)
            }
            return $null
            } else {
                throw $jcaughtN69417
            }
        }
        return $null
    }
    static [object] getInstance_5([object]$abeClientInformation, [string]$factoryName, [string]$className, [object]$hashMap, [object]$pageContext) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            $params = [object[]]::new(2)
            $classes = [object[]]::new(2)
            $abeFactory = [AbeFactory]::getInstance_0()
            $classes[0] = [JR]::getClass($hashMap)
            $classes[1] = $abeFactory.getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext')
            $params[0] = $hashMap
            $params[1] = $pageContext
            $anyType = $abeFactory.getInstance_4($abeClientInformation, $className, $classes, $params)
            return $anyType
        } catch {
            $jcaughtN70518 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70518, [LicensingException])) {
                $e = $jcaughtN70518
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $error_ = ((('Failed To Get Instance Args: HashMap=' + $hashMap.toString_0()) + ' PageContext=') + [JR]::str($pageContext))
                $logUtil_l.put_4($error_, ($factoryName + '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70518, [Exception])) {
                $e = $jcaughtN70518
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil_l.put_4($commonStrings.EXCEPTION, ($factoryName + '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e)
            }
            return $null
            } else {
                throw $jcaughtN70518
            }
        }
        return $null
    }
    static [object] getInstance_6($abeClientInformation, $factoryName, $className, $hashMap, $specialhashMap, $pageContext) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            $params = [object[]]::new(3)
            $classes = [object[]]::new(3)
            $abeFactory = [AbeFactory]::getInstance_0()
            $classes[0] = [JR]::getClass($hashMap)
            $classes[1] = [JR]::getClass($specialhashMap)
            $classes[2] = $abeFactory.getClass_2($abeClientInformation, 'javax.servlet.jsp.PageContext')
            $params[0] = $hashMap
            $params[1] = $specialhashMap
            $params[2] = $pageContext
            $anyType = $abeFactory.getInstance_4($abeClientInformation, $className, $classes, $params)
            return $anyType
        } catch {
            $jcaughtN71646 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71646, [LicensingException])) {
                $e = $jcaughtN71646
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $error_ = ((('Failed To Get Instance Args: HashMap=' + $hashMap.toString_0()) + ' PageContext=') + [JR]::str($pageContext))
                $logUtil_l.put_4($error_, ($factoryName + '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN71646, [Exception])) {
                $e = $jcaughtN71646
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil_l.put_4($commonStrings.EXCEPTION, ($factoryName + '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e)
            }
            return $null
            } else {
                throw $jcaughtN71646
            }
        }
        return $null
    }
    static [object] getInstance_3($abeClientInformation, $factoryName, $className) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            $anyType = [AbeFactory]::getInstance_0().getInstance_2($abeClientInformation, $className)
            return $anyType
        } catch {
            $jcaughtN72884 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72884, [LicensingException])) {
                $e = $jcaughtN72884
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil_l.put_4($commonStrings.EXCEPTION, ($factoryName + '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN72884, [Exception])) {
                $e = $jcaughtN72884
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil_l.put_4($commonStrings.EXCEPTION, ($factoryName + '->HelperFactory'), 'getInstance(String, String, HashMap, PageContext)', $e)
            }
            return $null
            } else {
                throw $jcaughtN72884
            }
        }
        return $null
    }
}


