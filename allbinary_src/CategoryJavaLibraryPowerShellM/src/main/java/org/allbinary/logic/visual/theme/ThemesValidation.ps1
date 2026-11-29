# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme

class ThemesValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $themeVector = $null

    [void] initFields_ThemesValidation() {
    }
    [object] jinit_ThemesValidation_0() {
        $this.jinit_Validation_0()
        $this.initFields_ThemesValidation()
        $this.themeVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] jinit_ThemesValidation_1([object]$node) {
        $this.jinit_Validation_0()
        $this.initFields_ThemesValidation()
        return $this
    }
    [object] jinit_ThemesValidation_1([object]$hashMap) {
        $this.jinit_Validation_0()
        $this.initFields_ThemesValidation()
        return $this
    }
    [object] isValid_0() {
        return $true
        return $null
    }
    [object] validationInfo_0() {
        return $null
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
        $node = $document.createElement_1([ThemesData]::getInstance_0().NAME)
        $size = $this.themeVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $themeDomNodeInterface = $this.themeVector.get_1($i)
            $node.appendChild_1($themeDomNodeInterface.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


