# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class DomNodeHelper : JObject {

    [void] initFields_DomNodeHelper() {
    }
    [object] jinit_DomNodeHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_DomNodeHelper()
        return $this
    }
    static [object] getFirstChildElement_1($parentNode) {
        $node = $parentNode.getFirstChild_0()
        if (((-not [JR]::isNull($node)) -and (-not [JR]::eq($node.getNodeType_0(), [Node]::ELEMENT_NODE)))) {
            $nodeList = $parentNode.getChildNodes_0()
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $node = $nodeList.item_1($index)
                if (([JR]::eq($node.getNodeType_0(), 1))) {
                    break
                }
            }
        }
        return $node
        return $null
    }
    static [object] getTextNodeValue_1($node) {
        $nodeTextNode = $node.getFirstChild_0()
        if ((-not [JR]::isNull($nodeTextNode))) {
            return $nodeTextNode.getNodeValue_0()
        } else {
            return [StringUtil]::getInstance_0().EMPTY_STRING
        }
        return $null
    }
    static [object] getTextNodeValue_2($nodeName, $nodeList) {
        $node = [DomSearchHelper]::getNode_2($nodeName, $nodeList)
        return [DomNodeHelper]::getTextNodeValue_1($node)
        return $null
    }
    static [object] getTextNodesValue_1($node) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $nodeList = $node.getChildNodes_0()
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $nodeTextNode = $nodeList.item_1($index)
            if (([JR]::eq($nodeTextNode.getNodeType_0(), [Node]::TEXT_NODE))) {
                if ((-not [JR]::isNull($nodeTextNode))) {
                    $stringBuffer.append_1($nodeTextNode.getNodeValue_0())
                }
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


