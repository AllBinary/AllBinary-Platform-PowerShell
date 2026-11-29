# Generated Code Do Not Modify
# package views.compound.objectConfig

class CompoundContextTransformInfoObjectConfig : GenericStoreTransformInfoObjectConfig {
    [object] $logUtil = $null

    [void] initFields_CompoundContextTransformInfoObjectConfig() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CompoundContextTransformInfoObjectConfig_2($abeClientInformation_l, $transformInfoInterface) {
        $this.jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation_l, $transformInfoInterface)
        $this.initFields_CompoundContextTransformInfoObjectConfig()
        return $this
    }
    [object] jinit_CompoundContextTransformInfoObjectConfig_3($abeClientInformation_l, $transformInfoInterface, $document_l) {
        $this.jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation_l, $transformInfoInterface, $document_l)
        $this.initFields_CompoundContextTransformInfoObjectConfig()
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] jinit_CompoundContextTransformInfoObjectConfig_4($abeClientInformation_l, $transformInfoInterface, $name, $type) {
        $this.jinit_GenericStoreTransformInfoObjectConfig_4($abeClientInformation_l, $transformInfoInterface, $name, $type)
        $this.initFields_CompoundContextTransformInfoObjectConfig()
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] get_0() {
        $storeName = $this.getTransformInfoInterface_0().getStoreName_0()
        $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
        $templateNameOverride = [StringUtil]::getInstance_0().getNonNull_1($httpTransformInfoInterface.getPropertiesHashMap_0().get_1([TransformInfoData]::getInstance_0().PARTIAL))
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($storeName)
        $stringBuffer.append_1($templateNameOverride)
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1([RootTransformInfoData]::NAME)
        $rootComponentInterface = [TransformFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $stringBuffer.toString_0(), $this.getTransformInfoInterface_0())
        $viewVector = $this.getTransformDomNodes_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Root View Called with: ' + [JR]::str($viewVector.size_0())), $this, 'get(transformInfoInterface)')
        }
        $rootView = $rootComponentInterface.view_0()
        $startXMLHeader = "<xsl:text disable-output-escaping=`"yes`" ><![CDATA["
        $endXMLHeader = ']]></xsl:text>'
        $size = $viewVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $objectConfigTransformInfoDomNode = $viewVector.get_1($index)
            $templateKey = $objectConfigTransformInfoDomNode.getReplaceKey_0()
            $componentInterface = [TransformFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $objectConfigTransformInfoDomNode.getTransformInfoInterface_0().getName_0(), $this.getTransformInfoInterface_0())
            $replacementViewString = $componentInterface.view_0()
            $replacementViewString = [DocumentToNode]::convertDocumentToNodeString_1($replacementViewString)
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($startXMLHeader)
            $stringBuffer.append_1($replacementViewString)
            $stringBuffer.append_1($endXMLHeader)
            $templateValue = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1('Replacing: ')
                $stringBuffer.append_1($templateKey)
                $stringBuffer.append_1(' with ')
                $stringBuffer.append_1($templateValue)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'get()')
            }
            $replace = [Replace]::new().jinit_Replace_2($templateKey, $templateValue)
            $rootView = $replace.all_1($rootView)
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('End: Result of a compound view: ' + $rootView), $this, 'get()')
        }
        return $rootView
        return $null
    }
    [object] createInputStream_0() {
        $completeTemplateViewBytes = $this.get_0().getBytes_0()
        $bais = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($completeTemplateViewBytes)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Template: ' + [JString]::newString_1($completeTemplateViewBytes).toString_0()), $this, 'createInputStream()')
        }
        return $bais
        return $null
    }
}


