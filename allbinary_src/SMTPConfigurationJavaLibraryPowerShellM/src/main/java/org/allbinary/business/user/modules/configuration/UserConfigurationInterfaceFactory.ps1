# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration

class UserConfigurationInterfaceFactory : JObject {
    static [object] $configurationName = 'DefaultUserConfiguration'

    [void] initFields_UserConfigurationInterfaceFactory() {
    }
    [object] jinit_UserConfigurationInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserConfigurationInterfaceFactory()
        return $this
    }
    static [object] getInstance_1([object]$document) {
        $configurationNode = [DomSearchHelper]::getNode_2([UserConfigurationData]::NAME, $document.getChildNodes_0())
        return [UserConfigurationView]::new().jinit_UserConfigurationView_1($configurationNode).getUserConfigurationInterface_0()
        return $null
    }
    static [object] getInstance_1([object]$userRole) {
        $abPath = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().USERCONFIGURATIONPATH), ((([UserConfigurationInterfaceFactory]::configurationName + $userRole.toString_0()) + [AbPathData]::getInstance_0().EXTENSION_SEP) + [UserConfigurationData]::UNCRYPTED_EXTENSION))
        $documentString = [CryptFileReader]::new().jinit_CryptFileReader_2([UserConfigurationData]::UNCRYPTED_EXTENSION, [UserConfigurationData]::ENCRYPTED_EXTENSION).get_1($abPath)
        $document = [DomDocumentHelper]::create_1($documentString)
        return [UserConfigurationInterfaceFactory]::getInstance_1($document)
        return $null
    }
    static [object] getInstance_0() {
        return [UserConfiguration]::new().jinit_UserConfiguration_0()
        return $null
    }
}


