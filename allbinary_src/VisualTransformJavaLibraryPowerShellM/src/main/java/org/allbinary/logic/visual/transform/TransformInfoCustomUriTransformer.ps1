# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform

class TransformInfoCustomUriTransformer : BasicTransformer {

    [void] initFields_TransformInfoCustomUriTransformer() {
    }
    [object] jinit_TransformInfoCustomUriTransformer_2($abeClientInformation_l, $transformInfoInterface_l) {
        $this.jinit_BasicTransformer_2($abeClientInformation_l, $transformInfoInterface_l)
        $this.initFields_TransformInfoCustomUriTransformer()
        $transformInfoObjectConfigInterface = [TransformInfoObjectConfigAndManipulatorFactory]::getInstance_0().getInstance_2($abeClientInformation_l, $transformInfoInterface_l)
        $this.setURIResolver_1([CustomUriResolver]::new().jinit_CustomUriResolver_2($transformInfoObjectConfigInterface.getImportUriPath_0(), $this.getURIResolver_0()))
        return $this
    }
}


