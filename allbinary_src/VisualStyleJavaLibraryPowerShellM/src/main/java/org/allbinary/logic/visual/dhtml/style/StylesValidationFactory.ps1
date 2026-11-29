# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style

class StylesValidationFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static StylesValidationFactory() {
        [StylesValidationFactory]::instance = [StylesValidationFactory]::new().jinit_StylesValidationFactory_0()
    }

    [void] initFields_StylesValidationFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [StylesValidationFactory]::instance
        return $null
    }
    [object] jinit_StylesValidationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StylesValidationFactory()
        return $this
    }
    [object] getInstance_1([object]$document) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $nodeList = $document.getElementsByTagName_1([StylesData]::getInstance_0().NAME)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Style Present: ' + [XmlDocumentHelper]::toString_1($document)), $this, $commonStrings.GET_INSTANCE)
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Styles Present: ' + [JR]::str($nodeList.getLength_0())), $this, $commonStrings.GET_INSTANCE)
        }
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $stylesNode = $nodeList.item_1($index)
            $styleNodeList = [DomSearchHelper]::getAllNodes_2([StyleData]::getInstance_0().NAME, $stylesNode.getChildNodes_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Number Of Style Nodes Present: ' + [JR]::str($styleNodeList.size_0())), $this, $commonStrings.GET_INSTANCE)
            }
            $styleNodesIndex = 0
            for (; ($styleNodesIndex -lt $styleNodeList.size_0()); $styleNodesIndex++) {
                $styleNode = $styleNodeList.get_1($styleNodesIndex)
                $cssElementStyleNodeList = [DomSearchHelper]::getAllNodes_2([CssElementData]::getInstance_0().NAME, $styleNode.getChildNodes_0())
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3(('Number Of Element Nodes Present: ' + [JR]::str($cssElementStyleNodeList.size_0())), $this, $commonStrings.GET_INSTANCE)
                }
                return [CssElementsValidationFactory]::getInstance_1($cssElementStyleNodeList)
            }
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3('No Style Present', $this, $commonStrings.GET_INSTANCE)
        }
        return [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $null
    }
    static [object] getInstance_1([object]$hashMap) {
        $stylesDocument = $hashMap.get_1([NameSpaceRequestParamData]::DOCUMENT)
        return [StylesValidationFactory]::getInstance_0().getInstance_1($stylesDocument)
        return $null
    }
}


