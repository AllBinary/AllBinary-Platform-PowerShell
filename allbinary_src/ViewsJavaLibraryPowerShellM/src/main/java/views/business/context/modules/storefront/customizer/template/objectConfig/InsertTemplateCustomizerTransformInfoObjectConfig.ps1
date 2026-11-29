# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template.objectConfig

class InsertTemplateCustomizerTransformInfoObjectConfig : NoTemplateTransformInfoObjectConfig {
    [object] $logUtil = $null

    [void] initFields_InsertTemplateCustomizerTransformInfoObjectConfig() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InsertTemplateCustomizerTransformInfoObjectConfig_1($transformInfoInterface) {
        $this.jinit_NoTemplateTransformInfoObjectConfig_1($transformInfoInterface)
        $this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig()
        return $this
    }
    [object] jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2($transformInfoInterface, $document_l) {
        $this.jinit_NoTemplateTransformInfoObjectConfig_2($transformInfoInterface, $document_l)
        $this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig()
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] jinit_InsertTemplateCustomizerTransformInfoObjectConfig_3($transformInfoInterface, $name, $type) {
        $this.jinit_NoTemplateTransformInfoObjectConfig_3($transformInfoInterface, $name, $type)
        $this.initFields_InsertTemplateCustomizerTransformInfoObjectConfig()
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [void] set_1($aParentViewName) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Setting: ' + $aParentViewName), $this, 'set()')
        }
        $document_l = $this.toXmlDoc_0()
        $parentComponentsNodeList = $document_l.getElementsByTagName_1([TransformInfosData]::getInstance_0().NAME)
        if (((-not [JR]::isNull($parentComponentsNodeList)) -and ($parentComponentsNodeList.getLength_0() -gt 0))) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Replacing', $this, 'set()')
            }
            $componentNode = $parentComponentsNodeList.item_1(0).getChildNodes_0().item_1(0)
            if ((-not [JR]::isNull($componentNode))) {
                $document_l.removeChild_1($componentNode)
            }
            $parentComponentsNodeList.item_1(0).appendChild_1([TransformInfoDomNodeView]::new().jinit_TransformInfoDomNodeView_1($aParentViewName).toXmlNode_1($document_l))
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Setting', $this, 'set()')
            }
            $objectConfigNode = $document_l.getElementsByTagName_1([TransformInfoObjectConfigData]::getInstance_0().NAME).item_1(0)
            $parentComponentsNode = $document_l.createElement_1([TransformInfosData]::getInstance_0().NAME)
            $objectConfigNode.appendChild_1($parentComponentsNode)
            $transformInfoDomNodeView = [TransformInfoDomNodeView]::new().jinit_TransformInfoDomNodeView_1($aParentViewName)
            $parentComponentsNode.appendChild_1($transformInfoDomNodeView.toXmlNode_1($document_l))
        }
    }
}


