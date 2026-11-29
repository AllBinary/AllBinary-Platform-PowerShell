# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoPropertiesFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransformInfoPropertiesFactory() {
        [TransformInfoPropertiesFactory]::instance = [TransformInfoPropertiesFactory]::new().jinit_TransformInfoPropertiesFactory_0()
    }

    [void] initFields_TransformInfoPropertiesFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformInfoPropertiesFactory]::instance
        return $null
    }
    [object] jinit_TransformInfoPropertiesFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoPropertiesFactory()
        return $this
    }
    [object] getInstance_1($node) {
        $transformInfoChildNodeList = $node.getChildNodes_0()
        $transformInfoData = [TransformInfoData]::getInstance_0()
        $attributes = $node.getAttributes_0()
        $attrNode = $attributes.getNamedItem_1($transformInfoData.NAME)
        $name = $attrNode.getValue_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3((([CommonLabels]::getInstance_0().NEXT + ' View Name: ') + $name), $this, 'toTransformInfoPropertiesHashMap()')
        }
        $labelNode = [DomSearchHelper]::getNodeNoThrow_2($transformInfoData.LABEL, $transformInfoChildNodeList)
        $label = [DomNodeHelper]::getTextNodesValue_1($labelNode)
        if (([JR]::isNull($label))) {
            $label = $name
        }
        $descriptionNode = [DomSearchHelper]::getNode_2($transformInfoData.DESCRIPTION, $transformInfoChildNodeList)
        $description = [DomNodeHelper]::getTextNodesValue_1($descriptionNode)
        $objectFileNode = [DomSearchHelper]::getNode_2($transformInfoData.OBJECTFILENAME, $transformInfoChildNodeList)
        $objectFileName = [DomNodeHelper]::getTextNodeValue_1($objectFileNode)
        $objectConfigFileNode = [DomSearchHelper]::getNode_2($transformInfoData.OBJECTCONFIGFILENAME, $transformInfoChildNodeList)
        $objectConfigFileName = [DomNodeHelper]::getTextNodeValue_1($objectConfigFileNode)
        $templateFileNode = [DomSearchHelper]::getNode_2($transformInfoData.TEMPLATEFILENAME, $transformInfoChildNodeList)
        $templateFileName = [DomNodeHelper]::getTextNodeValue_1($templateFileNode)
        $transformInfoProperties = [TransformInfoProperties]::new().jinit_TransformInfoProperties_6($name, $label, $description, $objectFileName, $objectConfigFileName, $templateFileName)
        return $transformInfoProperties
        return $null
    }
}


