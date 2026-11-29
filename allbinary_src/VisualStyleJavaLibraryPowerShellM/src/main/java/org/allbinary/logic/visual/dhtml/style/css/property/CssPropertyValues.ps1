# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property

class CssPropertyValues : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $propertyValueVector = $null

    [void] initFields_CssPropertyValues() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CssPropertyValues_0() {
        $this.jinit_JObject_0()
        $this.initFields_CssPropertyValues()
        $this.propertyValueVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] jinit_CssPropertyValues_1($node) {
        $this.jinit_JObject_0()
        $this.initFields_CssPropertyValues()
        $indexPropertyValueHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $this.propertyValueVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $cssPropertyNodeVector = [DomSearchHelper]::getAllNodes_2([CssPropertyValueData]::getInstance_0().NAME, $node.getChildNodes_0())
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().STYLE)) {
            $this.logUtil.putF_3(('Number Of Properties: ' + [JR]::str($cssPropertyNodeVector.size_0())), $this, 'CssProperties()')
        }
        $size = $cssPropertyNodeVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $cssPropertyValueNode = $cssPropertyNodeVector.get_1($index)
            $valueNode = [DomSearchHelper]::getNode_2([DomData]::VALUE, $cssPropertyValueNode.getChildNodes_0())
            $propertyValue = [DomNodeHelper]::getTextNodeValue_1($valueNode)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().STYLE)) {
                $this.logUtil.putF_3(('Property Value: ' + $propertyValue), $this, 'CssProperties()')
            }
            $indexNode = [DomSearchHelper]::getNode_2([DomData]::INDEX, $cssPropertyValueNode.getChildNodes_0())
            $indexValue = [DomNodeHelper]::getTextNodeValue_1($indexNode)
            $indexPropertyValueHashMap.put_2($indexValue, $propertyValue)
        }
        $size2 = $indexPropertyValueHashMap.keySet_0().size_0()
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $indexInt = $index
            $propertyValue = $indexPropertyValueHashMap.get_1($indexInt.toString_0())
            $this.propertyValueVector.add_1($propertyValue)
        }
        return $this
    }
    [object] toHashMap_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $cssPropertyValueData = [CssPropertyValueData]::getInstance_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $size = $this.propertyValueVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $value = $this.propertyValueVector.get_1($index)
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($cssPropertyValueData.NAME)
            $stringBuffer.append_1($commonSeps.BRACKET_OPEN)
            $stringBuffer.appendint_1($index)
            $stringBuffer.append_1($commonSeps.BRACKET_CLOSE)
            $hashMap.put_2($stringBuffer.toString_0(), $value)
            $index++
        }
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $hashMap = $this.toHashMap_0()
            $this.logUtil.putF_3(('CssPropertyValues HashMap: ' + $hashMap.toString_0()), $this, 'toXmlNode()')
        }
        return [ModDomHelper]::createNameValueIndexNodes_4($document, [CssPropertyData]::getInstance_0().VALUES, [CssPropertyValueData]::getInstance_0().NAME, $this.propertyValueVector)
        return $null
    }
}


