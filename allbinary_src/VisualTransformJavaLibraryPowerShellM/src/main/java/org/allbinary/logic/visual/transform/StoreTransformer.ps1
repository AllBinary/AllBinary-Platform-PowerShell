# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform

class StoreTransformer : BasicTransformer {

    [void] initFields_StoreTransformer() {
    }
    [object] jinit_StoreTransformer_2($abeClientInformation_l, $transformInfoInterface_l) {
        $this.jinit_BasicTransformer_2($abeClientInformation_l, $transformInfoInterface_l)
        $this.initFields_StoreTransformer()
        $this.setURIResolver_1([StoreUriResolver]::new().jinit_StoreUriResolver_2($this.getTransformInfoInterface_0(), $this.getURIResolver_0()))
        return $this
    }
}


