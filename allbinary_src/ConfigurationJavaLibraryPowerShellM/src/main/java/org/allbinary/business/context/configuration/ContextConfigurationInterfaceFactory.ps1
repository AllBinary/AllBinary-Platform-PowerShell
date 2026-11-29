# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration

class ContextConfigurationInterfaceFactory : JObject {
    static [object] $instance = $null

    static ContextConfigurationInterfaceFactory() {
        [ContextConfigurationInterfaceFactory]::instance = [ContextConfigurationInterfaceFactory]::new().jinit_ContextConfigurationInterfaceFactory_0()
    }

    [void] initFields_ContextConfigurationInterfaceFactory() {
    }
    static [object] getInstance_0() {
        return [ContextConfigurationInterfaceFactory]::instance
        return $null
    }
    [object] jinit_ContextConfigurationInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ContextConfigurationInterfaceFactory()
        return $this
    }
    [object] getInstance_1([object]$document) {
        $contextConfigurationData = [ContextConfigurationData]::getInstance_0()
        $contextConfigurationNode = [DomSearchHelper]::getNode_2($contextConfigurationData.NAME, $document.getChildNodes_0())
        return [ContextConfigurationView]::new().jinit_ContextConfigurationView_1($contextConfigurationNode).getContextConfigurationInterface_0()
        return $null
    }
    [object] getInstance_1([string]$contextName) {
        $abPath = [ContextConfigurationPathUtil]::getAbPath_1($contextName)
        $contextConfigurationData = [ContextConfigurationData]::getInstance_0()
        $documentString = [CryptFileReader]::new().jinit_CryptFileReader_2($contextConfigurationData.UNCRYPTED_EXTENSION, $contextConfigurationData.ENCRYPTED_EXTENSION).get_1($abPath)
        $document = [DomDocumentHelper]::create_1($documentString)
        return $this.getInstance_1($document)
        return $null
    }
}


