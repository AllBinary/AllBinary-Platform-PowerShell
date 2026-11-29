# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css

class CssElementsValidationFactory : JObject {

    [void] initFields_CssElementsValidationFactory() {
    }
    [object] jinit_CssElementsValidationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CssElementsValidationFactory()
        return $this
    }
    static [object] getInstance_1([object]$cssElementStyleNodeList) {
        $styles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $cssElementStyleNodeList.size_0()
        $cssElementStyleNode = $null
        $cssValidationInterface = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $cssElementStyleNode = $cssElementStyleNodeList.get_1($index)
            $cssValidationInterface = [CssElementValidationFactory]::getInstance_1($cssElementStyleNode)
            $styles.add_1($cssValidationInterface)
        }
        return $styles
        return $null
    }
    static [object] getInstance_1([object]$hashMap) {
        $styles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $styles
        return $null
    }
}


