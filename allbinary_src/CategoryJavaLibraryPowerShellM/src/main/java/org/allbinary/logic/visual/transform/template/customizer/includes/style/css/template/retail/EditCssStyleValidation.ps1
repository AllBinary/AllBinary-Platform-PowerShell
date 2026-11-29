# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

class EditCssStyleValidation : CssStyleValidation {
    static [string] $jinterfaces = ' ValidationInterface DomNodeInterface '

    [void] initFields_EditCssStyleValidation() {
    }
    [object] jinit_EditCssStyleValidation_0() {
        $this.jinit_CssStyleValidation_0()
        $this.initFields_EditCssStyleValidation()
        return $this
    }
    [object] jinit_EditCssStyleValidation_1([object]$document) {
        $this.jinit_CssStyleValidation_1($document)
        $this.initFields_EditCssStyleValidation()
        return $this
    }
    [object] jinit_EditCssStyleValidation_1([object]$hashMap) {
        $this.jinit_CssStyleValidation_1($hashMap)
        $this.initFields_EditCssStyleValidation()
        return $this
    }
    [object] isValid_0() {
        return ([CssStyleValidation]$this).isValid_0()
        return $null
    }
    [object] validationInfo_0() {
        return ([CssStyleValidation]$this).validationInfo_0()
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([StylesData]::getInstance_0().NAME)
        $styleNode = $document.createElement_1([StyleData]::getInstance_0().NAME)
        $node.appendChild_1($styleNode)
        $styleNode.appendChild_1([ColorsView]::new().jinit_ColorsView_0().toXmlNode_1($document))
        $size = $this.cssStyleElementVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $styleDomNodeInterface = $this.cssStyleElementVector.get_1($i)
            $styleNode.appendChild_1($styleDomNodeInterface.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


