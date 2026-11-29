# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform

class ContextTransformer : BasicTransformer {

    [void] initFields_ContextTransformer() {
    }
    [object] jinit_ContextTransformer_2($abeClientInformation_l, $transformInfoInterface_l) {
        $this.jinit_BasicTransformer_2($abeClientInformation_l, $transformInfoInterface_l)
        $this.initFields_ContextTransformer()
        $this.setURIResolver_1([ContextUriResolver]::new().jinit_ContextUriResolver_1($this.getURIResolver_0()))
        return $this
    }
}


