# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.configuration

class AdminConfiguration : JObject {
    static [string] $jinterfaces = ' AdminConfigurationInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $contextConfigurationInterface = $null

    [void] initFields_AdminConfiguration() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AdminConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_AdminConfiguration()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.contextConfigurationInterface = [ContextConfigurationInterfaceFactory]::getInstance_0().getInstance_1([AdminConfigurationData]::CONTEXTNAME)
        return $this
    }
    [object] jinit_AdminConfiguration_1([object]$request) {
        $this.jinit_JObject_0()
        $this.initFields_AdminConfiguration()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.getFormData_1([RequestParams]::new().jinit_RequestParams_1($request).toHashMap_0())
        return $this
    }
    [object] jinit_AdminConfiguration_1([object]$storeHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_AdminConfiguration()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.getFormData_1($storeHashMap)
        return $this
    }
    [void] getFormData_1($storeHashMap) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getFormData')
        $this.setContextConfigurationInterface_1([ContextConfiguration]::new().jinit_ContextConfiguration_1($storeHashMap))
    }
    [void] write_0() {
        $contextConfigurationDomDocumentMapping = [ContextConfigurationDomDocumentMapping]::new().jinit_ContextConfigurationDomDocumentMapping_1($this.getContextConfigurationInterface_0())
        $cryptFileWriter = [CryptFileWriter]::new().jinit_CryptFileWriter_2([ContextConfigurationData]::getInstance_0().UNCRYPTED_EXTENSION, [ContextConfigurationData]::getInstance_0().ENCRYPTED_EXTENSION)
        $cryptFileWriter.write_2([ContextConfigurationPathUtil]::getAbPath_1([AdminConfigurationData]::CONTEXTNAME), $contextConfigurationDomDocumentMapping.toXmlDoc_0())
    }
    [object] getContextConfigurationInterface_0() {
        return $this.contextConfigurationInterface
        return $null
    }
    [void] setContextConfigurationInterface_1($contextConfigurationInterface_l) {
        $this.contextConfigurationInterface = $contextConfigurationInterface_l
    }
}


