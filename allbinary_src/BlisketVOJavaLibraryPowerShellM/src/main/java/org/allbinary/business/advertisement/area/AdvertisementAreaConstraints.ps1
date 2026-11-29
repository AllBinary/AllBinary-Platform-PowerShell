# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.area

class AdvertisementAreaConstraints : JObject {
    static [string] $jinterfaces = ' AdvertisementAreaConstraintsInterface '
    [object] $displayInBrowserContraintsInterface = $null
    [object] $twoDimensionConstraintsInterface = $null

    [void] initFields_AdvertisementAreaConstraints() {
    }
    [object] jinit_AdvertisementAreaConstraints_1($document) {
        $this.jinit_JObject_0()
        $this.initFields_AdvertisementAreaConstraints()
        $node = [DomSearchHelper]::getNode_2([AdvertisementAreaData]::getInstance_0().NAME, $document.getChildNodes_0())
        $this.displayInBrowserContraintsInterface = [DisplayInBrowserContraints]::new().jinit_DisplayInBrowserContraints_1($node)
        $this.twoDimensionConstraintsInterface = [TwoDimensionalConstraint]::new().jinit_TwoDimensionalConstraint_1($node)
        return $this
    }
    [void] setDisplayInBrowserContraints_1($displayInBrowserContraintsInterface_l) {
        $this.displayInBrowserContraintsInterface = $displayInBrowserContraintsInterface_l
    }
    [void] getTwoDimensionContraints_1($twoDimensionConstraintsInterface_l) {
        $this.twoDimensionConstraintsInterface = $twoDimensionConstraintsInterface_l
    }
    [object] getDisplayInBrowserContraints_0() {
        return $this.displayInBrowserContraintsInterface
        return $null
    }
    [object] getTwoDimensionContraints_0() {
        return $this.twoDimensionConstraintsInterface
        return $null
    }
}


