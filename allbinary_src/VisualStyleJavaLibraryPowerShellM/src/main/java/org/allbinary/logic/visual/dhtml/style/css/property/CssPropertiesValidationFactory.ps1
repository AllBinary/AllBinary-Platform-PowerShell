# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property

class CssPropertiesValidationFactory : JObject {

    [void] initFields_CssPropertiesValidationFactory() {
    }
    [object] jinit_CssPropertiesValidationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CssPropertiesValidationFactory()
        return $this
    }
    static [object] getInstance_1([object]$nodeList) {
        $propertiesVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $node = $nodeList.item_1($index)
            if (($node.getNodeName_0().compareTo_1([CssPropertyData]::getInstance_0().NAME) -eq 0)) {
                $cssPropertyValidationInterface = [CssPropertyValidationFactory]::getInstance_1($node)
                $propertiesVector.add_1($cssPropertyValidationInterface)
            }
        }
        return $propertiesVector
        return $null
    }
    static [object] getInstance_1([object]$hashMap) {
        $styles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $styles
        return $null
    }
}


