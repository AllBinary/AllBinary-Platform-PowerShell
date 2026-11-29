# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template.objectConfig

class NoTemplateTransformInfoObjectConfig : TransformInfoObjectConfig {
    [object] $logUtil = $null

    [void] initFields_NoTemplateTransformInfoObjectConfig() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NoTemplateTransformInfoObjectConfig_1($transformInfoInterface) {
        $this.jinit_TransformInfoObjectConfig_1($transformInfoInterface)
        $this.initFields_NoTemplateTransformInfoObjectConfig()
        return $this
    }
    [object] jinit_NoTemplateTransformInfoObjectConfig_2($transformInfoInterface, $document_l) {
        $this.jinit_TransformInfoObjectConfig_2($transformInfoInterface, $document_l)
        $this.initFields_NoTemplateTransformInfoObjectConfig()
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] jinit_NoTemplateTransformInfoObjectConfig_3($transformInfoInterface, $name, $type) {
        $this.jinit_TransformInfoObjectConfig_3($transformInfoInterface, $name, $type)
        $this.initFields_NoTemplateTransformInfoObjectConfig()
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] generate_1($objectConfigDocument) {
        $docString = [XmlDocumentHelper]::toString_1($objectConfigDocument)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Initial ObjectConfig: ' + $docString), $this, 'generate()')
        }
        $storeName = $this.getTransformInfoInterface_0().getStoreName_0()
        $viewName = $this.getTransformInfoInterface_0().getName_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $VARKEY = [TransformInfoObjectConfigData]::getInstance_0().VARKEY
        $hashMap.put_2(($VARKEY + [StoreFrontData]::getInstance_0().NAME), $storeName)
        $hashMap.put_2(($VARKEY + [TransformInfoData]::getInstance_0().OWNER), $viewName)
        $pageName = [TransformTemplateCustomizerUtil]::getInstance_0().getPageNameHack_2($this.getTransformInfoInterface_0().getName_0(), $this.getTransformInfoInterface_0().getStoreName_0())
        $hashMap.put_2(($VARKEY + [TransformInfoData]::getInstance_0().PARTIAL), $pageName)
        $replace = [Replace]::new().jinit_Replace_1($hashMap)
        $newObjectConfigDocument = [DomDocumentHelper]::create_1($replace.all_1($docString))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Final ObjectConfig: ' + [XmlDocumentHelper]::toString_1($newObjectConfigDocument)), $this, 'generate()')
        }
        return $newObjectConfigDocument
        return $null
    }
}


