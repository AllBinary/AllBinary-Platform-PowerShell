# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

class TransformInfoObjectConfigGeneratorFactory : JObject {
    static [string] $jinterfaces = ' TransformInfoObjectConfigGeneratorFactoryInterface '
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransformInfoObjectConfigGeneratorFactory() {
        [TransformInfoObjectConfigGeneratorFactory]::instance = [TransformInfoObjectConfigGeneratorFactory]::new().jinit_TransformInfoObjectConfigGeneratorFactory_0()
    }

    [void] initFields_TransformInfoObjectConfigGeneratorFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformInfoObjectConfigGeneratorFactory]::instance
        return $null
    }
    [object] jinit_TransformInfoObjectConfigGeneratorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoObjectConfigGeneratorFactory()
        return $this
    }
    [object] getInstance_1($transformInfoInterface) {
        $type = $transformInfoInterface.getObjectConfigInterface_0().getOutputTypeName_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3(('Generating Instance for type: ' + $type), $this, $commonStrings.GET_INSTANCE)
        }
        if (((([JR]::isNull($type)) -or ($type.compareTo_1([InputOutputTypeData]::getInstance_0().RESPONSE) -eq 0)) -or $transformInfoInterface.isChild_0())) {
            return [BasicGenerator]::new().jinit_BasicGenerator_0()
        } elseif (($type.compareTo_1([InputOutputTypeData]::getInstance_0().FILE) -eq 0)) {
            return [StoreFileGenerator]::new().jinit_StoreFileGenerator_1($transformInfoInterface)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such TransformInfoObjectConfigGenerator Type'))
        }
        return $null
    }
}


