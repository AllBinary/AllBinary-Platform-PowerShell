# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property

class CssPropertyView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $commonStrings = $null
    [object] $cssProperty = $null

    [void] initFields_CssPropertyView() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_CssPropertyView_1([string]$name) {
        $this.jinit_JObject_0()
        $this.initFields_CssPropertyView()
        $this.cssProperty = [CssProperty]::new().jinit_CssProperty_1($name)
        return $this
    }
    [object] jinit_CssPropertyView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_CssPropertyView()
        $this.cssProperty = [CssProperty]::new().jinit_CssProperty_1($node)
        return $this
    }
    [object] jinit_CssPropertyView_1([object]$cssProperty_l) {
        $this.jinit_JObject_0()
        $this.initFields_CssPropertyView()
        $this.cssProperty = $cssProperty_l
        return $this
    }
    [object] getProperty_0() {
        return $this.cssProperty
        return $null
    }
    [object] toXmlNode_1($document) {
        return $this.cssProperty.toXmlNode_1($document)
        return $null
    }
}


