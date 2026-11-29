# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration

class ContextConfigurationData : JObject {
    [object] $NAME = $null
    [object] $UNCRYPTED_EXTENSION = $null
    [object] $ENCRYPTED_EXTENSION = $null
    static [object] $instance = $null

    static ContextConfigurationData() {
        [ContextConfigurationData]::instance = [ContextConfigurationData]::new().jinit_ContextConfigurationData_0()
    }

    [void] initFields_ContextConfigurationData() {
        $this.NAME = 'CONTEXT_CONFIGURATION_NAME'
        $this.UNCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().UNCRYPTED_EXTENSION
        $this.ENCRYPTED_EXTENSION = [CommonDataFileStrings]::getInstance_0().ENCRYPTED_EXTENSION
    }
    static [object] getInstance_0() {
        return [ContextConfigurationData]::instance
        return $null
    }
    [object] jinit_ContextConfigurationData_0() {
        $this.jinit_JObject_0()
        $this.initFields_ContextConfigurationData()
        return $this
    }
}


