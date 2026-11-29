# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoObjectFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransformInfoObjectFactory() {
        [TransformInfoObjectFactory]::instance = [TransformInfoObjectFactory]::new().jinit_TransformInfoObjectFactory_0()
    }

    [void] initFields_TransformInfoObjectFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformInfoObjectFactory]::instance
        return $null
    }
    [object] jinit_TransformInfoObjectFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoObjectFactory()
        return $this
    }
    [object] getInstance_2($abeClientInformation, $transformInfoInterface) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORY)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.putF_3(('Creating View: ' + $transformInfoInterface.getName_0()), $this, $commonStrings.GET_INSTANCE)
            }
            $params = [object[]]::new(1)
            $classes = [object[]]::new(1)
            $classes[0] = [TransformInfoInterface]
            $params[0] = $transformInfoInterface
            $anyType = [AbeFactory]::getInstance_0().getInstance_4($abeClientInformation, $transformInfoInterface.getObjectFile_0(), $classes, $params)
            if (([JR]::isNull($anyType))) {
                if ((-not [JR]::isNull($transformInfoInterface))) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1("`nNo Such View Name: ")
                    $stringBuffer.append_1($transformInfoInterface.getName_0())
                    $stringBuffer.append_1("`nNo Such View Object: ")
                    $stringBuffer.append_1($transformInfoInterface.getObjectFile_0())
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.toString_0()))
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such View Object since transformInfo is null'))
                }
            }
            return $anyType
        } catch {
            $jcaughtN70145 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70145, [LicensingException])) {
                $e = $jcaughtN70145
            $error_ = 'Failed To Get Instance: '
            if ((-not [JR]::isNull($transformInfoInterface))) {
                $error_ = ($error_ + $transformInfoInterface.getName_0())
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($error_, $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70145, [Exception])) {
                $e = $jcaughtN70145
            $error_ = 'Failed To Get Instance: '
            if ((-not [JR]::isNull($transformInfoInterface))) {
                $error_ = ($error_ + $transformInfoInterface.getName_0())
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($error_, $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70145
            }
        }
        return $null
    }
}


