# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig

class OverrideStoreTransformInfoObjectConfig : GenericStoreTransformInfoObjectConfig {

    [void] initFields_OverrideStoreTransformInfoObjectConfig() {
    }
    [object] jinit_OverrideStoreTransformInfoObjectConfig_2($abeClientInformation_l, $transformInfoInterface) {
        $this.jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation_l, $transformInfoInterface)
        $this.initFields_OverrideStoreTransformInfoObjectConfig()
        return $this
    }
    [object] jinit_OverrideStoreTransformInfoObjectConfig_3($abeClientInformation_l, $transformInfoInterface, $document_l) {
        $this.jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation_l, $transformInfoInterface, $document_l)
        $this.initFields_OverrideStoreTransformInfoObjectConfig()
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] jinit_OverrideStoreTransformInfoObjectConfig_4($abeClientInformation_l, $transformInfoInterface, $name, $type) {
        $this.jinit_GenericStoreTransformInfoObjectConfig_4($abeClientInformation_l, $transformInfoInterface, $name, $type)
        $this.initFields_OverrideStoreTransformInfoObjectConfig()
        $this.setDocument_1($this.generate_1($this.toXmlDoc_0()))
        return $this
    }
    [object] generate_1($objectConfigDocument) {
        $newObjectConfigDocument = ([GenericStoreTransformInfoObjectConfig]$this).generate_1($objectConfigDocument)
        return $newObjectConfigDocument
        return $null
    }
}


