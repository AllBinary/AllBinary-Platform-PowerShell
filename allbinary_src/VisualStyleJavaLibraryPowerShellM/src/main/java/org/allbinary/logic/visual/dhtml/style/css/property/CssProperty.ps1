# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property

class CssProperty : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $propertyName = $null
    [object] $cssPropertyValues = $null

    [void] initFields_CssProperty() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CssProperty_1([string]$name) {
        $this.jinit_JObject_0()
        $this.initFields_CssProperty()
        $this.propertyName = $name
        $this.cssPropertyValues = [CssPropertyValues]::new().jinit_CssPropertyValues_0()
        return $this
    }
    [object] jinit_CssProperty_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_CssProperty()
        $propertyNode = [DomSearchHelper]::getNode_2([DomData]::VALUE, $node.getChildNodes_0())
        $this.propertyName = [DomNodeHelper]::getTextNodeValue_1($propertyNode)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().STYLE)) {
            $this.logUtil.putF_3(('Name: ' + $this.getName_0()), $this, 'CssProperty()')
        }
        $propertyValuesNode = [DomSearchHelper]::getNode_2([CssPropertyData]::getInstance_0().VALUES, $node.getChildNodes_0())
        $this.cssPropertyValues = [CssPropertyValues]::new().jinit_CssPropertyValues_1($propertyValuesNode)
        return $this
    }
    [object] getName_0() {
        return $this.propertyName
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([CssPropertyData]::getInstance_0().NAME, $this.propertyName)
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.toHashMap_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('CssView HashMap: ' + $hashMap.toString_0()), $this, 'toXmlNode()')
        }
        $node = [ModDomHelper]::createNameValueNodes_3($document, [CssPropertyData]::getInstance_0().NAME, $this.propertyName)
        $node.appendChild_1($this.cssPropertyValues.toXmlNode_1($document))
        return $node
        return $null
    }
}


