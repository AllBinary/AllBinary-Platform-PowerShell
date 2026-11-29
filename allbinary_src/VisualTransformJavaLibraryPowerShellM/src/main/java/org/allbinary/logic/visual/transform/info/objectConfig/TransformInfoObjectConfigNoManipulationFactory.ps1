# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigNoManipulationFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransformInfoObjectConfigNoManipulationFactory() {
        [TransformInfoObjectConfigNoManipulationFactory]::instance = [TransformInfoObjectConfigNoManipulationFactory]::new().jinit_TransformInfoObjectConfigNoManipulationFactory_0()
    }

    [void] initFields_TransformInfoObjectConfigNoManipulationFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformInfoObjectConfigNoManipulationFactory]::instance
        return $null
    }
    [object] jinit_TransformInfoObjectConfigNoManipulationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoObjectConfigNoManipulationFactory()
        return $this
    }
    [object] getInstance_2($transformInfoInterface, $objectConfigFileAbPath) {
        try {
            $transformInfoObjectConfigData = [TransformInfoObjectConfigData]::getInstance_0()
            $data = [CryptFileReader]::new().jinit_CryptFileReader_2($transformInfoObjectConfigData.UNCRYPTED_EXTENSION, $transformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1($objectConfigFileAbPath)
            return [TransformInfoObjectConfig]::new().jinit_TransformInfoObjectConfig_2($transformInfoInterface, [DomDocumentHelper]::create_1($data))
        } catch {
            $jcaughtN69954 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69954, [Exception])) {
                $e = $jcaughtN69954
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Could Not Load Object Config', $this, $commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69954
            }
        }
        return $null
    }
}


