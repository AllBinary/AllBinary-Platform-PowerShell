# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigAndManipulatorFactory : TransformInfoObjectConfigAndManipulatorFactoryBase {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransformInfoObjectConfigAndManipulatorFactory() {
        [TransformInfoObjectConfigAndManipulatorFactory]::instance = [TransformInfoObjectConfigAndManipulatorFactory]::new().jinit_TransformInfoObjectConfigAndManipulatorFactory_0()
    }

    [void] initFields_TransformInfoObjectConfigAndManipulatorFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformInfoObjectConfigAndManipulatorFactory]::instance
        return $null
    }
    [object] jinit_TransformInfoObjectConfigAndManipulatorFactory_0() {
        $this.jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0()
        $this.initFields_TransformInfoObjectConfigAndManipulatorFactory()
        return $this
    }
    [object] getInstance_3([object]$abeClientInformation, [object]$transformInfoInterface, [object]$objectConfigFileAbPath) {
        try {
            $data = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoObjectConfigData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoObjectConfigData]::getInstance_0().ENCRYPTED_EXTENSION).get_1($objectConfigFileAbPath)
            return $this.getInstance_3($abeClientInformation, $transformInfoInterface, [DomDocumentHelper]::create_1($data))
        } catch {
            $jcaughtN71327 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71327, [Exception])) {
                $e = $jcaughtN71327
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Could Not Load Object Config', [TransformInfoObjectConfigAndManipulatorFactory]::getInstance_0(), $this.commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71327
            }
        }
        return $null
    }
    [object] getInstance_2($abeClientInformation, $transformInfoInterface) {
        try {
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if (((-not [JR]::isNull($transformInfoInterface)) -and (-not $stringValidationUtil.isEmpty_1($transformInfoInterface.getStoreName_0())))) {
                return [GenericStoreTransformInfoObjectConfig]::new().jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation, $transformInfoInterface)
            } else {
                return [TransformInfoObjectConfig]::new().jinit_TransformInfoObjectConfig_1($transformInfoInterface)
            }
        } catch {
            $jcaughtN71794 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71794, [Exception])) {
                $e = $jcaughtN71794
            $error_ = 'Failed To Get Instance: '
            if ((-not [JR]::isNull($transformInfoInterface))) {
                $error_ = ($error_ + $transformInfoInterface.getName_0())
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, [TransformInfoObjectConfigAndManipulatorFactory]::getInstance_0(), $this.commonStrings.GET_INSTANCE, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71794
            }
        }
        return $null
    }
    [object] getInstance_3([object]$abeClientInformation, [object]$transformInfoInterface, [object]$document) {
        try {
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if (((-not [JR]::isNull($transformInfoInterface)) -and (-not $stringValidationUtil.isEmpty_1($transformInfoInterface.getStoreName_0())))) {
                return [GenericStoreTransformInfoObjectConfig]::new().jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation, $transformInfoInterface, $document)
            } else {
                return [TransformInfoObjectConfig]::new().jinit_TransformInfoObjectConfig_2($transformInfoInterface, $document)
            }
        } catch {
            $jcaughtN72389 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72389, [Exception])) {
                $e = $jcaughtN72389
            $error_ = 'Failed To Get Instance: '
            if ((-not [JR]::isNull($transformInfoInterface))) {
                $error_ = ($error_ + $transformInfoInterface.getName_0())
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERFACTORYERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, [TransformInfoObjectConfigAndManipulatorFactory]::getInstance_0(), 'getInstance(document)', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72389
            }
        }
        return $null
    }
}


