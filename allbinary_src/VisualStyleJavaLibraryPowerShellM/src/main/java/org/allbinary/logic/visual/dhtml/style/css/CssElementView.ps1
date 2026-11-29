# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css

class CssElementView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $TITLE_5 = $null
    [object] $DESCRIPTION_11 = $null
    [object] $value = $null
    [object] $title_0 = $null
    [object] $description_0 = $null
    [object] $cssElementVector = $null
    [object] $cssPropertyVector = $null

    [void] initFields_CssElementView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.TITLE_5 = 'title'
        $this.DESCRIPTION_11 = 'description'
    }
    [object] jinit_CssElementView_0() {
        $this.jinit_JObject_0()
        $this.initFields_CssElementView()
        $this.cssPropertyVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $this.title_0 = $stringUtil.EMPTY_STRING
        $this.description_0 = $stringUtil.EMPTY_STRING
        $this.value = $stringUtil.EMPTY_STRING
        return $this
    }
    [object] jinit_CssElementView_1($node) {
        $this.jinit_JObject_0()
        $this.initFields_CssElementView()
        try {
            $valueNode = [DomSearchHelper]::getNode_2([DomData]::VALUE, $node.getChildNodes_0())
            $this.value = [DomNodeHelper]::getTextNodeValue_1($valueNode)
            $titleValueNode = [DomSearchHelper]::getNodeNoThrow_2($this.TITLE_5, $node.getChildNodes_0())
            if ((-not [JR]::isNull($titleValueNode))) {
                $this.title_0 = [DomNodeHelper]::getTextNodeValue_1($titleValueNode)
            } else {
                $stringUtil = [StringUtil]::getInstance_0()
                $this.title_0 = $stringUtil.EMPTY_STRING
            }
            $descriptionValueNode = [DomSearchHelper]::getNodeNoThrow_2($this.DESCRIPTION_11, $node.getChildNodes_0())
            if ((-not [JR]::isNull($descriptionValueNode))) {
                $this.description_0 = [DomNodeHelper]::getTextNodeValue_1($descriptionValueNode)
            } else {
                $this.description_0 = [StringUtil]::getInstance_0().EMPTY_STRING
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Value: ').append_1($this.value).append_1("`nTitle: ").append_1($this.title_0).append_1("`nDescription: ").append_1($this.description_0).toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
            }
            $cssElementStyleNodeVector = [DomSearchHelper]::getAllNodes_2([CssElementData]::getInstance_0().NAME, $node.getChildNodes_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Child Css Elements: ' + [JR]::str($cssElementStyleNodeVector.size_0())), $this, 'CssElementView()')
            }
            $this.cssElementVector = [CssElementsValidationFactory]::getInstance_1($cssElementStyleNodeVector)
            $nodeList = $node.getChildNodes_0()
            $this.cssPropertyVector = [CssPropertiesValidationFactory]::getInstance_1($nodeList)
        } catch {
            $jcaughtN71075 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71075, [Exception])) {
                $e = $jcaughtN71075
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4([StringMaker]::new().jinit_StringMaker_0().append_1('Value: ').append_1($this.value).append_1("`nTitle: ").append_1($this.title_0).append_1("`nDescription: ").append_1($this.description_0).toString_0(), $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('CssElementView'))
            } else {
                throw $jcaughtN71075
            }
        }
        return $this
    }
    [object] getValue_0() {
        return $this.value
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([DomData]::VALUE, $this.value)
        $hashMap.put_2($this.TITLE_5, $this.title_0)
        $hashMap.put_2($this.DESCRIPTION_11, $this.description_0)
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.toHashMap_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('CssView HashMap: ' + $hashMap.toString_0()), $this, 'toXmlNode')
        }
        $node = [ModDomHelper]::createNodeWithValueNodes_3($document, [CssElementData]::getInstance_0().NAME, $hashMap)
        $size = $this.cssPropertyVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $cssPropertyDomNodeInterface = $this.cssPropertyVector.get_1($index)
            $node.appendChild_1($cssPropertyDomNodeInterface.toXmlNode_1($document))
        }
        $size2 = $this.cssElementVector.size_0()
        $index = 0
        for (; ($index -lt $size2); $index++) {
            $cssElementDomNodeInterface = $this.cssElementVector.get_1($index)
            $node.appendChild_1($cssElementDomNodeInterface.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


