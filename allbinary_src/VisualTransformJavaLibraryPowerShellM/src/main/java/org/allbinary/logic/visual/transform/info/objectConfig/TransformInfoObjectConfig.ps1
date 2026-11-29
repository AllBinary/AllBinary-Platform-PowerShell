# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfig : JObject {
    static [string] $jinterfaces = ' TransformInfoObjectConfigInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $ownerTransformInfoInterface = $null
    [object] $document = $null
    [object] $outputTypeName = $null

    [void] initFields_TransformInfoObjectConfig() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_TransformInfoObjectConfig_1($transformInfoInterface) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoObjectConfig()
        $this.ownerTransformInfoInterface = $transformInfoInterface
        $this.createDocument_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('TransformInfo: ')
            if ((-not [JR]::isNull($this.ownerTransformInfoInterface))) {
                $stringBuffer.append_1($this.ownerTransformInfoInterface.getName_0())
            } else {
                $stringBuffer.append_1('No Owner!?#@')
            }
            $stringBuffer.append_1("`nConstructed with document: ")
            $stringBuffer.append_1($this.toString_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'Constructor(TransformInfoInterface)')
        }
        return $this
    }
    [object] jinit_TransformInfoObjectConfig_2($transformInfoInterface, $document_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoObjectConfig()
        $this.ownerTransformInfoInterface = $transformInfoInterface
        $this.document = $document_l
        $node = [DomSearchHelper]::getNodeNoThrow_2([OutputTypeData]::getInstance_0().NAME, $this.getRootNode_0().getChildNodes_0())
        if ((-not [JR]::isNull($node))) {
            $this.setOutputTypeName_1([DomNodeHelper]::getTextNodeValue_1($node))
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('TransformInfo: ')
            if ((-not [JR]::isNull($this.ownerTransformInfoInterface))) {
                $stringBuffer.append_1($this.ownerTransformInfoInterface.getName_0())
            } else {
                $stringBuffer.append_1('No Owner!?#@')
            }
            $stringBuffer.append_1("`nConstructed with document: ")
            $stringBuffer.append_1($this.toString_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'Constructor(TransformInfoInterface, Document)')
        }
        return $this
    }
    [object] jinit_TransformInfoObjectConfig_3($transformInfoInterface, $name, $type) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoObjectConfig()
        $this.ownerTransformInfoInterface = $transformInfoInterface
        $this.createDocument_0()
        $configNameAttr = $this.document.createAttribute_1([TransformInfoObjectConfigData]::getInstance_0().NAME)
        $configNameAttr.setValue_1($name)
        $objectConfigNode = $this.document.getElementsByTagName_1([TransformInfoObjectConfigData]::getInstance_0().NAME).item_1(0)
        $objectConfigNode.appendChild_1($configNameAttr)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('TransformInfo: ')
            if ((-not [JR]::isNull($this.ownerTransformInfoInterface))) {
                $stringBuffer.append_1($this.ownerTransformInfoInterface.getName_0())
            } else {
                $stringBuffer.append_1('No Owner!?#@')
            }
            $stringBuffer.append_1("`nConstructed with document: ")
            $stringBuffer.append_1($this.toString_0())
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'Constructor(TransformInfoInterface, name, type)')
        }
        return $this
    }
    [void] createDocument_0() {
        $this.document = [DomDocumentHelper]::create_0()
        $objectConfigNode = $this.document.createElement_1([TransformInfoObjectConfigData]::getInstance_0().NAME)
        $this.document.appendChild_1($objectConfigNode)
    }
    [object] getTransformInfoInterface_0() {
        return $this.ownerTransformInfoInterface
        return $null
    }
    [object] toXmlDoc_0() {
        return $this.document
        return $null
    }
    [void] setDocument_1($document_l) {
        $this.document = $document_l
    }
    [object] containsView_1($transformInfoInterface) {
        $objectConfigNode = $this.document.getElementsByTagName_1([TransformInfoObjectConfigData]::getInstance_0().NAME).item_1(0)
        $viewNodeList = $objectConfigNode.getChildNodes_0()
        $numberOfViews = $viewNodeList.getLength_0()
        $index = 0
        for (; ($index -lt $numberOfViews); $index++) {
            $viewNode = $viewNodeList.item_1($index)
            $viewAttributes = $viewNode.getAttributes_0()
            $attrNode = $viewAttributes.getNamedItem_1([TransformInfoData]::getInstance_0().NAME)
            if (($transformInfoInterface.getName_0().compareTo_1($attrNode.getValue_0()) -eq 0)) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] getTemplateAttributes_0() {
        $componentNode = $this.document.getElementsByTagName_1([TransformInfoObjectConfigData]::getInstance_0().NAME).item_1(0)
        return $componentNode.getAttributes_0()
        return $null
    }
    [object] getName_0() {
        $attrNode = $this.getTemplateAttributes_0().getNamedItem_1([TransformInfoObjectConfigData]::getInstance_0().NAME)
        return $attrNode.getValue_0()
        return $null
    }
    [void] setName_1($name) {
        $attrNode = $this.getTemplateAttributes_0().getNamedItem_1([TransformInfoObjectConfigData]::getInstance_0().NAME)
        $attrNode.setValue_1($name)
    }
    [object] getNodeVector_1($nodeName) {
        $componentsNodeList = $this.document.getElementsByTagName_1($nodeName)
        if (((-not [JR]::isNull($componentsNodeList)) -and ($componentsNodeList.getLength_0() -gt 0))) {
            $viewNodeVector = [DomSearchHelper]::getAllNodes_2([TransformInfoData]::getInstance_0().NAME, $componentsNodeList.item_1(0).getChildNodes_0())
            $numberOfViews = $viewNodeVector.size_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Number Of ')
                $stringBuffer.append_1($nodeName)
                $stringBuffer.append_1(' Nodes: ')
                $stringBuffer.appendint_1($numberOfViews)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'getNodeVector(nodename)')
            }
            return $viewNodeVector
        }
        return [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $null
    }
    [object] getTransformDomNodes_1($nodeName) {
        $viewVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $viewNodeVector = $this.getNodeVector_1($nodeName)
        $size = $viewNodeVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $viewNode = $viewNodeVector.get_1($index)
            $viewVector.add_1([TransformInfoDomNode]::new().jinit_TransformInfoDomNode_1($viewNode))
        }
        return $viewVector
        return $null
    }
    [object] getTransforms_1($nodeName) {
        $viewVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $viewNodeVector = $this.getNodeVector_1($nodeName)
        $size = $viewNodeVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $viewNode = $viewNodeVector.get_1($index)
            $viewVector.add_1([TransformInfoDomNode]::new().jinit_TransformInfoDomNode_1($viewNode).getTransformInfoInterface_0())
        }
        return $viewVector
        return $null
    }
    [object] getTransformsGroup_1($group) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Started: ' + $group), $this, 'getTransformsGroup()')
        }
        $viewVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $GROUP = [TransformInfosData]::getInstance_0().GROUP
        $componentsNodeList = $this.document.getElementsByTagName_1($GROUP)
        if (((-not [JR]::isNull($componentsNodeList)) -and ($componentsNodeList.getLength_0() -gt 0))) {
            $componentsNode = $componentsNodeList.item_1(0)
            $length = $componentsNodeList.getLength_0()
            $index = 0
            for (; ($index -lt $length); $index++) {
                $node = $componentsNodeList.item_1($index)
                $attributes = $node.getAttributes_0()
                $attrNode = $attributes.getNamedItem_1($GROUP)
                $value = $attrNode.getValue_0()
                if (($value.compareTo_1($group) -eq 0)) {
                    $componentsNode = $node
                    break
                }
            }
            $viewNodeVector = [DomSearchHelper]::getAllNodes_2([TransformInfoData]::getInstance_0().NAME, $componentsNode.getChildNodes_0())
            $numberOfViews = $viewNodeVector.size_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Number Of Nodes: ' + [JR]::str($numberOfViews)), $this, 'getTransformsGroup()')
            }
            $size = $viewNodeVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $viewNode = $viewNodeVector.get_1($index)
                $viewVector.add_1([TransformInfoDomNode]::new().jinit_TransformInfoDomNode_1($viewNode))
            }
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                if (([JR]::isNull($componentsNodeList))) {
                    $this.logUtil.putF_3('Number Of Nodes: NULL', $this, 'getTransformsGroup()')
                } else {
                    $this.logUtil.putF_3('Number Of Nodes: 0', $this, 'getTransformsGroup()')
                }
            }
        }
        return $viewVector
        return $null
    }
    [object] getTransformDomNodes_0() {
        return $this.getTransformDomNodes_1([TransformInfosData]::getInstance_0().GROUP)
        return $null
    }
    [object] getTransforms_0() {
        return $this.getTransforms_1([TransformInfosData]::getInstance_0().NAME)
        return $null
    }
    [object] getGroupTransforms_0() {
        return $this.getTransforms_1([TransformInfosData]::getInstance_0().GROUP)
        return $null
    }
    [object] getParentTransforms_0() {
        return $this.getTransforms_1([TransformInfoData]::getInstance_0().PARENT)
        return $null
    }
    [object] getRootNode_0() {
        return $this.document.getElementsByTagName_1([TransformInfoObjectConfigData]::getInstance_0().NAME).item_1(0)
        return $null
    }
    [void] setOutputTypeName_1($outputTypeName_l) {
        $this.outputTypeName = $outputTypeName_l
    }
    [object] getOutputTypeName_0() {
        return $this.outputTypeName
        return $null
    }
    [object] getInputOutputTypeName_0() {
        $node = [DomSearchHelper]::getNode_2([InputOutputTypeData]::getInstance_0().NAME, $this.getRootNode_0().getChildNodes_0())
        return [DomNodeHelper]::getTextNodeValue_1($node)
        return $null
    }
    [object] getInputOutputTypeFile_0() {
        $node = [DomSearchHelper]::getNode_2([InputOutputTypeData]::getInstance_0().FILE, $this.getRootNode_0().getChildNodes_0())
        return [DomNodeHelper]::getTextNodeValue_1($node)
        return $null
    }
    [object] getImportUriPath_0() {
        $node = [DomSearchHelper]::getNode_2([XslData]::getInstance_0().ROOT_IMPORT_URI, $this.getRootNode_0().getChildNodes_0())
        return [DomNodeHelper]::getTextNodeValue_1($node)
        return $null
    }
    [object] toString_0() {
        try {
            if ((-not [JR]::isNull($this.document))) {
                return [XmlDocumentHelper]::toString_1($this.document)
            } else {
                return $null
            }
        } catch {
            $jcaughtN77946 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77946, [Exception])) {
                $e = $jcaughtN77946
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.putF_3('DOM Document error', $this, $this.commonStrings.TOSTRING)
            }
            return $null
            } else {
                throw $jcaughtN77946
            }
        }
        return $null
    }
}


