# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoDomNode : JObject {
    [object] $logUtil = $null
    [object] $transformInfoInterface = $null
    [object] $mappedName = $null

    [void] initFields_TransformInfoDomNode() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoDomNode_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoDomNode()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Constructing TransformInfo From TransformInfoDomNode: ' + [JR]::str($node.getNodeName_0())), $this, 'TransformInfoDomNode(Node node)')
        }
        $transformInfoData = [TransformInfoData]::getInstance_0()
        $attributes = $node.getAttributes_0()
        $attrNode = $attributes.getNamedItem_1($transformInfoData.NAME)
        $name = $attrNode.getValue_0()
        $nodeList = $node.getChildNodes_0()
        if (($nodeList.getLength_0() -gt 1)) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Constructing Complete TransformInfo Node For: ')
                $stringBuffer.append_1($name)
                $stringBuffer.append_1(' with ')
                $stringBuffer.appendint_1([JR]::d2i($nodeList.getLength_0()))
                $stringBuffer.append_1(' children')
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'TransformInfoObjectConfigComponent(Node node)')
            }
            $objectFileNameNode = [DomSearchHelper]::getNode_2($transformInfoData.OBJECTFILENAME, $nodeList)
            $objectFileName = [DomNodeHelper]::getTextNodeValue_1($objectFileNameNode)
            $objectConfigFileNameNode = [DomSearchHelper]::getNode_2($transformInfoData.OBJECTCONFIGFILENAME, $nodeList)
            $objectConfigFileName = [DomNodeHelper]::getTextNodeValue_1($objectConfigFileNameNode)
            $templateFileNameNode = [DomSearchHelper]::getNode_2($transformInfoData.TEMPLATEFILENAME, $nodeList)
            $templateFileName = [DomNodeHelper]::getTextNodeValue_1($templateFileNameNode)
            $dataFileNameNode = [DomSearchHelper]::getNode_2($transformInfoData.DATAFILENAME, $nodeList)
            $dataFileName = [DomNodeHelper]::getTextNodeValue_1($dataFileNameNode)
            $this.transformInfoInterface = [TransformInfo]::new().jinit_TransformInfo_5($name, $objectFileName, $objectConfigFileName, $templateFileName, $dataFileName)
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Constructing Partial TransformInfo Node For: ')
                $stringBuffer.append_1($name)
                $stringBuffer.append_1(' with ')
                $stringBuffer.appendint_1([JR]::d2i($nodeList.getLength_0()))
                $stringBuffer.append_1(' children')
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'TransformInfoObjectConfigComponent(Node node)')
            }
            $this.transformInfoInterface = [TransformInfo]::new().jinit_TransformInfo_1($name)
        }
        $templateAttrNode = $attributes.getNamedItem_1($transformInfoData.MAPPED)
        if ((-not [JR]::isNull($templateAttrNode))) {
            $this.mappedName = $templateAttrNode.getValue_0()
        } else {
            $this.mappedName = $this.getTransformInfoInterface_0().getName_0()
        }
        return $this
    }
    [object] jinit_TransformInfoDomNode_1([object]$transformInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoDomNode()
        $this.transformInfoInterface = $transformInfoInterface_l
        $this.mappedName = $transformInfoInterface_l.getName_0()
        return $this
    }
    [object] jinit_TransformInfoDomNode_2([object]$transformInfoInterface_l, [string]$mappedName_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoDomNode()
        $this.transformInfoInterface = $transformInfoInterface_l
        $this.mappedName = $mappedName_l
        return $this
    }
    [object] jinit_TransformInfoDomNode_2([string]$name, [string]$mappedName_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoDomNode()
        $this.transformInfoInterface = [TransformInfo]::new().jinit_TransformInfo_1($name)
        $this.mappedName = $mappedName_l
        return $this
    }
    [object] getTransformInfoInterface_0() {
        return $this.transformInfoInterface
        return $null
    }
    [object] getMappedName_0() {
        return $this.mappedName
        return $null
    }
    [object] getReplaceKey_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("<transform:component name=`"")
        $stringBuffer.append_1('body')
        $stringBuffer.append_1("`"/>")
        $key = $stringBuffer.toString_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Component Key: ' + $key), $this, 'getReplaceKey()')
        }
        return $key
        return $null
    }
}


