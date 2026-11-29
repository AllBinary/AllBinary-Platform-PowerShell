# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info

class TransformInfoHttpStoreNoManipulation : TransformInfoHttpStore {

    [void] initFields_TransformInfoHttpStoreNoManipulation() {
    }
    [object] jinit_TransformInfoHttpStoreNoManipulation_2($propertiesHashMap, $pageContext) {
        $this.jinit_TransformInfoHttpStore_2($propertiesHashMap, $pageContext)
        $this.initFields_TransformInfoHttpStoreNoManipulation()
        return $this
    }
    [void] setObjectConfigFile_1($value) {
        $this.setObjectConfigFileName_1($value)
        $this.setObjectConfigInterface_1([TransformInfoObjectConfigNoManipulationFactory]::getInstance_0().getInstance_2($this, $this.getObjectConfigFilePath_0()))
    }
    [void] setObjectConfig_1($value) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Should not set from config'))
    }
}


