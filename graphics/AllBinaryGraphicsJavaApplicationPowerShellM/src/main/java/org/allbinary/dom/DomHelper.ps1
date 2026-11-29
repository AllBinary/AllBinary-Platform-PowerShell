# Generated Code Do Not Modify
# package org.allbinary.dom

class DomHelper : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static DomHelper() {
        [DomHelper]::instance = [DomHelper]::new().jinit_DomHelper_0()
    }

    [void] initFields_DomHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [DomHelper]::instance
        return $null
    }
    [object] jinit_DomHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_DomHelper()
        return $this
    }
    [object] createDocument_0() {
        try {
            $factory = [DocumentBuilderFactory]::newInstance_0()
            $builder = $factory.newDocumentBuilder_0()
            $document = $builder.newDocument_0()
            return $document
        } catch {
            $jcaughtN68919 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68919, [Exception])) {
                $e = $jcaughtN68919
            return $null
            } else {
                throw $jcaughtN68919
            }
        }
        return $null
    }
    [object] createDocument_1($xmlFile) {
        try {
            $factory = [DocumentBuilderFactory]::newInstance_0()
            $builder = $factory.newDocumentBuilder_0()
            $document = $builder.parse_1($xmlFile)
            return $document
        } catch {
            $jcaughtN69139 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69139, [Exception])) {
                $e = $jcaughtN69139
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69139
            }
        }
        return $null
    }
    [object] toString_1($document) {
        try {
            $domSource = [DOMSource]::new().jinit_DOMSource_1($document)
            $byteArrayOutputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $streamResult = [StreamResult]::new().jinit_StreamResult_1($byteArrayOutputStream)
            $copyTransformerFactory = [TransformerFactory]::newInstance_0()
            $copyTransformer = $copyTransformerFactory.newTransformer_0()
            $copyTransformer.transform_2($domSource, $streamResult)
            return $byteArrayOutputStream.toString_0()
        } catch {
            $jcaughtN69406 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69406, [Exception])) {
                $e = $jcaughtN69406
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69406
            }
        }
        return $null
    }
    [void] save_2($file, $document) {
        try {
            $copyTransformerFactory = [TransformerFactory]::newInstance_0()
            $copyTransformer = $copyTransformerFactory.newTransformer_0()
            $domSource = [DOMSource]::new().jinit_DOMSource_1($document)
            $file.createNewFile_0()
            $streamResult = [StreamResult]::new().jinit_StreamResult_1($file)
            $copyTransformer.transform_2($domSource, $streamResult)
        } catch {
            $jcaughtN69805 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69805, [Exception])) {
                $e = $jcaughtN69805
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69805
            }
        }
    }
    [object] getChildNodeList_2($nodeName, $nodeList) {
        $numberOfNodes = $nodeList.getLength_0()
        $index = 0
        for (; ($index -lt $numberOfNodes); $index++) {
            $node = $nodeList.item_1($index)
            if (($node.getNodeName_0().compareTo_1($nodeName) -eq 0)) {
                return $node.getChildNodes_0()
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(($nodeName + ' Node Not Found')))
        return $null
    }
    [object] getChildrenWithoutTextNodes_2($nodeName, $nodeList) {
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $childNodeList = $this.getChildNodeList_2($nodeName, $nodeList)
        $numberOfChildren = $childNodeList.getLength_0()
        $index = 0
        for (; ($index -lt $numberOfChildren); $index++) {
            $node = $childNodeList.item_1($index)
            if ((-not [JR]::eq($node.getNodeType_0(), [Node]::TEXT_NODE))) {
                $list.add_1($node)
            }
        }
        return $list
        return $null
    }
    [object] getWithoutTextNodes_1($nodeList) {
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $numberOfChildren = $nodeList.getLength_0()
        $index = 0
        for (; ($index -lt $numberOfChildren); $index++) {
            $node = $nodeList.item_1($index)
            if ((-not [JR]::eq($node.getNodeType_0(), [Node]::TEXT_NODE))) {
                $list.add_1($node)
            }
        }
        return $list
        return $null
    }
    [object] searchNodeList_2([string]$nodeName, [object]$nodeList) {
        $numberOfNodes = $nodeList.getLength_0()
        $index = 0
        for (; ($index -lt $numberOfNodes); $index++) {
            $node = $nodeList.item_1($index)
            $this.logUtil.putF_3(('NodeName: ' + [JR]::str($node.getNodeName_0())), $this, 'searchNodeList')
            if (($node.getNodeName_0().compareTo_1($nodeName) -eq 0)) {
                return $node
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(($nodeName + ' Node Not Found in search')))
        return $null
    }
    [object] searchNodeList_2([string]$nodeName, [object]$nodeList) {
        $numberOfNodes = $nodeList.size_0()
        $index = 0
        for (; ($index -lt $numberOfNodes); $index++) {
            $node = $nodeList.get_1($index)
            $this.logUtil.putF_3(('NodeName: ' + [JR]::str($node.getNodeName_0())), $this, 'searchNodeList')
            if (($node.getNodeName_0().compareTo_1($nodeName) -eq 0)) {
                return $node
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1(($nodeName + ' Node Not Found in search')))
        return $null
    }
}


