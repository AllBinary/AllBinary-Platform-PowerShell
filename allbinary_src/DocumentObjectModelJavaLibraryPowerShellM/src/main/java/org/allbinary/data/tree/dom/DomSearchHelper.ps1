# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class DomSearchHelper : JObject {

    [void] initFields_DomSearchHelper() {
    }
    [object] jinit_DomSearchHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_DomSearchHelper()
        return $this
    }
    static [object] getNodeNoThrow_2($nodeName, $nodeList) {
        $numberOfNodes = $nodeList.getLength_0()
        $index = 0
        for (; ($index -lt $numberOfNodes); $index++) {
            $node = $nodeList.item_1($index)
            if (($node.getNodeName_0().compareTo_1($nodeName) -eq 0)) {
                return $node
            }
        }
        return $null
        return $null
    }
    static [object] getNode_2($nodeName, $nodeList) {
        $node = [DomSearchHelper]::getNodeNoThrow_2($nodeName, $nodeList)
        if ((-not [JR]::isNull($node))) {
            return $node
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(($nodeName + ' Node Not Found in search')))
        }
        return $null
    }
    static [object] getChildNodeList_2($nodeName, $nodeList) {
        $node = [DomSearchHelper]::getNode_2($nodeName, $nodeList)
        return $node.getChildNodes_0()
        return $null
    }
    static [object] getAllNodes_2($nodeName, $nodeList) {
        $vector = [DomSearchHelper]::getAllNodesNoThrow_2($nodeName, $nodeList)
        if (([JR]::isNull($vector))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(($nodeName + ' Node Not Found in search')))
        } else {
            return $vector
        }
        return $null
    }
    static [object] getAllNodesNoThrow_2($nodeName, $nodeList) {
        $nodeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $numberOfNodes = $nodeList.getLength_0()
        $index = 0
        for (; ($index -lt $numberOfNodes); $index++) {
            $node = $nodeList.item_1($index)
            if (($node.getNodeName_0().compareTo_1($nodeName) -eq 0)) {
                $nodeVector.add_1($node)
            }
        }
        return $nodeVector
        return $null
    }
}


