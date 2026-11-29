# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class ModDomHelper : JObject {

    [void] initFields_ModDomHelper() {
    }
    [object] jinit_ModDomHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_ModDomHelper()
        return $this
    }
    static [object] createTextNode_3($document, $name, $text) {
        $newValueNode = $document.createElement_1($name)
        $newValueTextNode = $document.createTextNode_1($text)
        $newValueNode.appendChild_1($newValueTextNode)
        return $newValueNode
        return $null
    }
    static [object] createValueNode_2($document, $text) {
        return [ModDomHelper]::createTextNode_3($document, [DomData]::VALUE, $text)
        return $null
    }
    static [object] createNameNode_2($document, $text) {
        return [ModDomHelper]::createTextNode_3($document, [DomData]::NAME, $text)
        return $null
    }
    static [object] createIndexNode_2($document, $index) {
        return [ModDomHelper]::createTextNode_3($document, [DomData]::INDEX, $index.toString_0())
        return $null
    }
    static [object] createNameValueNodes_4([object]$document, [string]$elementName, [string]$nameText, [string]$valueText) {
        $newNode = $document.createElement_1($elementName)
        $newNode.appendChild_1([ModDomHelper]::createNameNode_2($document, $nameText))
        $newNode.appendChild_1([ModDomHelper]::createValueNode_2($document, $valueText))
        return $newNode
        return $null
    }
    static [object] createNameValueNodes_3([object]$document, [string]$elementNameAndNameText, [string]$valueText) {
        $newNode = [ModDomHelper]::createNameValueNodes_4($document, $elementNameAndNameText, $elementNameAndNameText, $valueText)
        return $newNode
        return $null
    }
    static [object] createNameValueIndexNodes_4([object]$document, [string]$elementNameAndNameText, [int]$index, [string]$valueText) {
        $newNode = [ModDomHelper]::createNameValueNodes_3($document, $elementNameAndNameText, $valueText)
        $newNode.appendChild_1([ModDomHelper]::createIndexNode_2($document, $index))
        return $newNode
        return $null
    }
    static [object] createNameValueNodes_3([object]$document, [string]$rootNode, [object]$hashMap) {
        $node = $document.createElement_1($rootNode)
        return [ModDomHelper]::createNameValueNodes_3($document, $node, $hashMap)
        return $null
    }
    static [object] createNameValueNodes_3([object]$document, [object]$node, [object]$hashMap) {
        $stringUtil = [StringUtil]::getInstance_0()
        $keySet = $hashMap.keySet_0()
        $keyArray = $keySet.toArray_0()
        $size = $keyArray.Length
        $i = 0
        for (; ($i -lt $size); $i++) {
            $objectKey = $keyArray[$i]
            $name = $objectKey
            $anyType = $hashMap.get_1($objectKey)
            if (([JR]::isNull($anyType))) {
                $value = $stringUtil.EMPTY_STRING
                $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name, $value))
            } elseif ([JR]::instanceOf($anyType, [JString])) {
                $value = $stringUtil.getNonNull_1($anyType)
                $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name, $value))
            } elseif ([JR]::instanceOf($anyType, [HashMap])) {
                $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name, $hashMap))
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('HashMap value is the wrong instance and is: ' + [ClassUtil]::viewAll_2($anyType, [CommonSeps]::getInstance_0().NEW_LINE))))
            }
        }
        return $node
        return $null
    }
    static [object] createNameValueNodes_4([object]$document, [string]$rootNodeName, [string]$duplicateNodeName, [object]$valueVector) {
        $stringUtil = [StringUtil]::getInstance_0()
        $node = $document.createElement_1($rootNodeName)
        $size = $valueVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $value = $stringUtil.getNonNull_1($valueVector.get_1($i))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $duplicateNodeName, $value))
        }
        return $node
        return $null
    }
    static [object] createNameValueIndexNodes_4([object]$document, [string]$rootNodeName, [string]$duplicateNodeName, [object]$valueVector) {
        $stringUtil = [StringUtil]::getInstance_0()
        $node = $document.createElement_1($rootNodeName)
        $size = $valueVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $value = $stringUtil.getNonNull_1($valueVector.get_1($index))
            $node.appendChild_1([ModDomHelper]::createNameValueIndexNodes_4($document, $duplicateNodeName, $index, $value))
        }
        return $node
        return $null
    }
    static [object] createNodeWithValueNodes_3([object]$document, [string]$rootNode, [object]$hashMap) {
        $node = $document.createElement_1($rootNode)
        return [ModDomHelper]::createNodeWithValueNodes_3($document, $node, $hashMap)
        return $null
    }
    static [object] createNodeWithValueNodes_3([object]$document, [object]$node, [object]$hashMap) {
        $stringUtil = [StringUtil]::getInstance_0()
        $keySet = $hashMap.keySet_0()
        $keyArray = $keySet.toArray_0()
        $size = $keyArray.Length
        $i = 0
        for (; ($i -lt $size); $i++) {
            $name = $keyArray[$i]
            $anyType = $hashMap.get_1($name)
            $value = $stringUtil.getNonNull_1($anyType)
            $node.appendChild_1([ModDomHelper]::createTextNode_3($document, $name, $value))
        }
        return $node
        return $null
    }
}


