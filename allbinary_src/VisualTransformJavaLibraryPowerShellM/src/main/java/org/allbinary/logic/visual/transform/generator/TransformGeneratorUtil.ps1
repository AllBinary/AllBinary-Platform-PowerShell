# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.generator

class TransformGeneratorUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransformGeneratorUtil() {
        [TransformGeneratorUtil]::instance = [TransformGeneratorUtil]::new().jinit_TransformGeneratorUtil_0()
    }

    [void] initFields_TransformGeneratorUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformGeneratorUtil]::instance
        return $null
    }
    [object] jinit_TransformGeneratorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformGeneratorUtil()
        return $this
    }
    [void] generate_3([object]$abeClientInformation, [object]$transformInfoInterface, [object]$ownerTransformInfoInterface) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Generating View: ' + $transformInfoInterface.getName_0()), $this, 'generate()')
            }
            $componentInterface = [TransformFactory]::getInstance_0().getInstance_3($abeClientInformation, $transformInfoInterface.getName_0(), $ownerTransformInfoInterface)
            $result = $componentInterface.view_0()
            $httpTransformInfoInterface = $componentInterface.getTransformInfoInterface_0()
            $inputOutputTypeData = [InputOutputTypeData]::getInstance_0()
            if (($result.indexOf_1('<HTML>') -ge 0)) {
                $httpTransformInfoInterface.getPropertiesHashMap_0().put_2($inputOutputTypeData.NAME, $inputOutputTypeData.DEFAULT)
            } else {
                $httpTransformInfoInterface.getPropertiesHashMap_0().put_2($inputOutputTypeData.NAME, $inputOutputTypeData.DEFAULT_FRAGMENT)
            }
            [StoreFileGenerator]::new().jinit_StoreFileGenerator_1($componentInterface.getTransformInfoInterface_0()).process_1($result)
        } catch {
            $jcaughtN70868 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70868, [Exception])) {
                $e = $jcaughtN70868
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate a view', $this, 'generate()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70868
            }
        }
    }
    [void] generate_3([object]$abeClientInformation, [object]$transformInfoDomNode, [object]$ownerTransformInfoInterface) {
        $this.generate_3($abeClientInformation, $transformInfoDomNode.getTransformInfoInterface_0(), $ownerTransformInfoInterface)
    }
}


