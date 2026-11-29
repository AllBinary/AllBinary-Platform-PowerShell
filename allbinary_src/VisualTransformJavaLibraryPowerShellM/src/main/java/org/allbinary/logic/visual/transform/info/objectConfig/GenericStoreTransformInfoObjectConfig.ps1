# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig

class GenericStoreTransformInfoObjectConfig : TransformInfoObjectConfig {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null

    [void] initFields_GenericStoreTransformInfoObjectConfig() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation_l, $transformInfoInterface) {
        $this.jinit_TransformInfoObjectConfig_1($transformInfoInterface)
        $this.initFields_GenericStoreTransformInfoObjectConfig()
        $this.abeClientInformation = $abeClientInformation_l
        return $this
    }
    [object] jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation_l, $transformInfoInterface, $document_l) {
        $this.jinit_TransformInfoObjectConfig_2($transformInfoInterface, $document_l)
        $this.initFields_GenericStoreTransformInfoObjectConfig()
        $this.abeClientInformation = $abeClientInformation_l
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] jinit_GenericStoreTransformInfoObjectConfig_4($abeClientInformation_l, $transformInfoInterface, $name, $type) {
        $this.jinit_TransformInfoObjectConfig_3($transformInfoInterface, $name, $type)
        $this.initFields_GenericStoreTransformInfoObjectConfig()
        $this.abeClientInformation = $abeClientInformation_l
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] generate_1($objectConfigDocument) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('TransformInfo: ')
            if ((-not [JR]::isNull($this.getTransformInfoInterface_0()))) {
                $stringBuffer.append_1($this.getTransformInfoInterface_0().getName_0())
            } else {
                $stringBuffer.append_1('No Owner!?#@')
            }
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'generate()')
        }
        $transformInfoHttpStoreInterface = $this.getTransformInfoInterface_0()
        $objectConfigDocumentString = [XmlDocumentHelper]::toString_1($objectConfigDocument)
        $replaceHashMap = $this.createReplaceHashMap_2($transformInfoHttpStoreInterface, $objectConfigDocumentString)
        return $this.generate_2($objectConfigDocumentString, $replaceHashMap)
        return $null
    }
    [object] createReplaceHashMap_2($transformInfoHttpStoreInterface, $objectConfigDocumentString) {
        $storeName = $transformInfoHttpStoreInterface.getStoreName_0()
        $hashMap = $this.createHashMap_2($transformInfoHttpStoreInterface, $objectConfigDocumentString)
        $transformInfoObjectConfigData = [TransformInfoObjectConfigData]::getInstance_0()
        $hashMap.put_2(($transformInfoObjectConfigData.VARKEY + [StoreFrontData]::getInstance_0().NAME), $storeName)
        $pageName = [TransformTemplateCustomizerUtil]::getInstance_0().getPageNameHack_2($this.getTransformInfoInterface_0().getName_0(), $storeName)
        $hashMap.put_2(($transformInfoObjectConfigData.VARKEY + [TransformInfoData]::getInstance_0().PARTIAL), $pageName)
        return $hashMap
        return $null
    }
    [object] createHashMap_2($transformInfoHttpStoreInterface, $objectConfigDocumentString) {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $storeName = $transformInfoHttpStoreInterface.getStoreName_0()
        $propertiesHashMap = $transformInfoHttpStoreInterface.getPropertiesHashMap_0()
        $templateNameOverride = [StringUtil]::getInstance_0().getNonNull_1($propertiesHashMap.get_1([TransformInfoData]::getInstance_0().PARTIAL))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('TemplateNameOverride: ' + $templateNameOverride), $this, 'generate()')
        }
        $templateNameStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $templateNameStringBuffer.append_1($storeName)
        $templateNameStringBuffer.append_1($templateNameOverride)
        $templateNameStringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $templateNameStringBuffer.append_1([RootTransformInfoData]::NAME)
        $templateNameKey = ([TransformInfoObjectConfigData]::getInstance_0().VARKEY + [TransformInfoData]::getInstance_0().OWNER)
        if (($objectConfigDocumentString.indexOf_1($templateNameKey) -ne [JR]::i32(-1))) {
            $templateInterface = [TransformTemplateFactory]::getInstance_0().getInstance_4($this.abeClientInformation, $templateNameStringBuffer.toString_0(), $transformInfoHttpStoreInterface.getPropertiesHashMap_0(), $transformInfoHttpStoreInterface.getPageContext_0())
            $selectedTemplate = $templateInterface.getName_0()
            $hashMap.put_2($templateNameKey, $selectedTemplate)
        }
        return $hashMap
        return $null
    }
    [object] generate_2($objectConfigDocumentString, $hashMap) {
        $replace = [Replace]::new().jinit_Replace_1($hashMap)
        $newObjectConfigDocument = [DomDocumentHelper]::create_1($replace.all_1($objectConfigDocumentString))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Final ObjectConfig: ' + [XmlDocumentHelper]::toString_1($newObjectConfigDocument)), $this, 'generate()')
        }
        return $newObjectConfigDocument
        return $null
    }
}


