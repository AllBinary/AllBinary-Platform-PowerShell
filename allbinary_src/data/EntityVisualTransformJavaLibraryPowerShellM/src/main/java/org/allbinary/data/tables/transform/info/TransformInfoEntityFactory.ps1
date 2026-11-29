# Generated Code Do Not Modify
# package org.allbinary.data.tables.transform.info

class TransformInfoEntityFactory : JObject {

    [void] initFields_TransformInfoEntityFactory() {
    }
    [object] jinit_TransformInfoEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoEntityFactory()
        return $this
    }
    static [object] getInstance_3($transformInfoObjectConfigGeneratorFactoryInterface, $transformInfoObjectConfigAndManipulatorFactoryInterface, $transformInfoFactoryInterface) {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [TransformInfoEntity]::new().jinit_TransformInfoEntity_3($transformInfoObjectConfigGeneratorFactoryInterface, $transformInfoObjectConfigAndManipulatorFactoryInterface, $transformInfoFactoryInterface)
        } catch {
            $jcaughtN71579 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71579, [Exception])) {
                $e = $jcaughtN71579
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'TransformInfoEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71579
            }
        }
        return $null
    }
}


