# Generated Code Do Not Modify
# package views.compound

class CompoundTransform : AbTransformer {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null

    [void] initFields_CompoundTransform() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_CompoundTransform_1($transformInfoInterface_l) {
        $this.jinit_AbTransformer_1($transformInfoInterface_l)
        $this.initFields_CompoundTransform()
        $this.setURIResolver_1([StoreUriResolver]::new().jinit_StoreUriResolver_2($this.getTransformInfoInterface_0(), $this.getURIResolver_0()))
        $objectConfig = [CompoundContextTransformInfoObjectConfig]::new().jinit_CompoundContextTransformInfoObjectConfig_3($this.abeClientInformation, $this.getTransformInfoInterface_0(), $this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(("`nObjectConfig: `n" + $objectConfig.toString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $templateInputStream = $objectConfig.createInputStream_0()
        $this.setInputStream_1($templateInputStream)
        return $this
    }
}


